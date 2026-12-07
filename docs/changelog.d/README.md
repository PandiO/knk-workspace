# Changelog fragments

**Status:** Current · **Last updated:** 2026-12-07 (created, PandiO/knk-workspace#1070)

Every feature branch writes its changelog entry here as one file instead of editing
[`docs/CHANGELOG.md`](../CHANGELOG.md), so parallel branches don't conflict on the top of the changelog
([global instructions, "Branches" rule 13](../ai-agents/GLOBAL_AGENT_INSTRUCTIONS.md#branches-releases-and-risk-tiers)).
At a release the manager moves the fragments into the changelog under the release's heading and deletes them
([`knk-manager`](../../.claude/skills/knk-manager/SKILL.md) § 6.2).

1. **Name:** `<issue>-<slug>.md`, the same as the feature branch without `feature/`
   (`feature/1063-road-status-console` → `1063-road-status-console.md`). One fragment per feature; a chain writes one
   for its parent issue and extends it per link.
2. **Content:** one list item in the changelog's format: a bold title, the issue link, one sentence a player
   understands, then the detail, the branch and PRs, and an "Admin steps" sub-list ("none" when there are none).
3. A fragment is merged with its feature into `main`. It stays here until the next release, so `docs/changelog.d/`
   lists what is on `main` but not released yet.
4. Work that finished into `next` before its promotion keeps its entry in `docs/CHANGELOG.md` as before.

Example:

```markdown
- **`/knk road status` also writes to the console** ([PandiO/knk-workspace#1063](https://github.com/PandiO/knk-workspace/issues/1063))
  — staff running the command from the server console now see the same report as in game. knk-plugin branch
  `feature/1063-road-status-console` (PR into `main`).
  1. Admin steps: none.
```
