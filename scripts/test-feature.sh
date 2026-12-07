#!/usr/bin/env bash
# test-feature.sh: put every K&K repo on one feature branch, to test that feature on its own.
#
# Usage:
#   scripts/test-feature.sh <branch>     check out <branch> in every repo that has it, `main` in the others
#   scripts/test-feature.sh main         back to `main` everywhere
#   scripts/test-feature.sh --list       list the feature branches waiting on origin, per repo
#
# Global agent instructions, "Branches" rule 7 (PandiO/knk-workspace#1070). The repos are looked up under
# Repository/ in this workspace or next to it. A repo with uncommitted changes stops the run before anything is
# checked out. The script never builds, deploys or touches a database: it prints what to do next, including a
# database reset when the migrations change between the branch you were on and the one you go to.

set -u

ROOT=$(cd "$(dirname "$0")/.." && pwd)
REPOS="knk-web-api knk-plugin knk-web-app knk-workspace"

find_repo() {
  local name="$1" dir
  if [ "$name" = "knk-workspace" ]; then echo "$ROOT"; return; fi
  for dir in "$ROOT/Repository/$name" "$ROOT/../$name"; do
    if [ -d "$dir/.git" ] || [ -f "$dir/.git" ]; then (cd "$dir" && pwd); return; fi
  done
}

# API migrations, without designer files and the model snapshot.
migrations_at() {
  git -C "$1" ls-tree -r --name-only "$2" -- Migrations 2>/dev/null \
    | grep -E '\.cs$' | grep -v -E '\.Designer\.cs$|ModelSnapshot\.cs$' | sort
}

if [ $# -ne 1 ] || [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
  sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
  exit 2
fi

if [ "$1" = "--list" ]; then
  for name in $REPOS; do
    dir=$(find_repo "$name")
    [ -n "$dir" ] || { echo "== $name: no clone found"; continue; }
    git -C "$dir" fetch -q --prune origin || echo "   (fetch failed, showing the last known state)"
    echo "== $name"
    git -C "$dir" for-each-ref --sort=-committerdate \
      --format='%(refname:lstrip=3)|%(committerdate:short)' 'refs/remotes/origin/feature/' |
    while IFS='|' read -r b d; do
      ahead=$(git -C "$dir" rev-list --count "origin/main..origin/$b")
      behind=$(git -C "$dir" rev-list --count "origin/$b..origin/main")
      [ "$ahead" -gt 0 ] || continue
      echo "   $b  ($d, $ahead ahead of main, $behind behind)"
    done
  done
  exit 0
fi

BRANCH="$1"

# 1. Nothing uncommitted anywhere.
dirty=0
for name in $REPOS; do
  dir=$(find_repo "$name")
  [ -n "$dir" ] || continue
  if [ -n "$(git -C "$dir" status --porcelain --untracked-files=no)" ]; then
    echo "$name has uncommitted changes ($dir): commit or stash them first."
    dirty=1
  fi
done
[ "$dirty" -eq 0 ] || exit 1

# 2. Check out the branch, or main where it doesn't exist.
found=0
api_dir="" ; api_before=""
for name in $REPOS; do
  dir=$(find_repo "$name")
  if [ -z "$dir" ]; then echo "== $name: no clone found under Repository/ or next to the workspace, skipped"; continue; fi
  git -C "$dir" fetch -q --prune origin || { echo "== $name: fetch failed, skipped"; continue; }
  target=main
  if git -C "$dir" rev-parse -q --verify "refs/remotes/origin/$BRANCH" >/dev/null; then target="$BRANCH"; found=1; fi
  before=$(git -C "$dir" rev-parse HEAD)
  if ! git -C "$dir" checkout -q "$target" 2>/dev/null; then
    echo "== $name: could not check out $target"; continue
  fi
  if ! git -C "$dir" merge -q --ff-only "origin/$target" 2>/dev/null; then
    echo "== $name: local $target has commits origin doesn't; left as it is (check it by hand)"
  fi
  if [ "$target" = main ]; then
    echo "== $name: main ($(git -C "$dir" log -1 --format='%h %cs'))"
  else
    ahead=$(git -C "$dir" rev-list --count origin/main..HEAD)
    behind=$(git -C "$dir" rev-list --count HEAD..origin/main)
    echo "== $name: $target ($(git -C "$dir" log -1 --format='%h %cs'), $ahead commits ahead of main, $behind behind)"
    [ "$behind" -eq 0 ] || echo "   behind main: the session merges main in before the merge (\"Branches\" rule 4)"
    case "$name" in
      knk-plugin)
        git -C "$dir" diff --quiet origin/main...HEAD -- knk-paper/src/main/resources/config.yml ||
          echo "   config.yml changed: merge the new keys into the dev server's config by hand (see the PR's Admin steps)" ;;
      knk-web-app)
        git -C "$dir" diff --quiet origin/main...HEAD -- package.json package-lock.json ||
          echo "   dependencies changed: run npx npm@11 install" ;;
    esac
  fi
  if [ "$name" = knk-web-api ]; then api_dir="$dir"; api_before="$before"; fi
done

[ "$found" -eq 1 ] || [ "$BRANCH" = main ] || echo "No repo has origin/$BRANCH: everything is on main. Check the name with --list."

# 3. Migrations between the previous state and this one.
if [ -n "$api_dir" ]; then
  gone=$(comm -23 <(migrations_at "$api_dir" "$api_before") <(migrations_at "$api_dir" HEAD))
  new=$(comm -13 <(migrations_at "$api_dir" "$api_before") <(migrations_at "$api_dir" HEAD))
  if [ -n "$gone" ]; then
    echo
    echo "The dev database may hold migrations this branch doesn't have:"
    printf '   %s\n' $gone
    echo "Reset it from knk-dev-db-seed before testing, then apply this branch's migrations."
  elif [ -n "$new" ]; then
    echo
    echo "New migrations on this branch:"
    printf '   %s\n' $new
    echo "Apply them (dotnet ef database update in knk-web-api). Going back to main later needs a database reset."
  fi
fi

cat <<EOF

Next, as usual: knk-web-api  dotnet run
                knk-plugin   ./gradlew :knk-paper:dev
                knk-web-app  npm start
Smoke steps: the PR's Testing section. Good? Reply "merge #<issue>" on the daily digest (or merge the PRs yourself).
EOF
