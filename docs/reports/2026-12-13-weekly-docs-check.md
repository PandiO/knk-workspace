# Weekly docs drift check — 2026-12-13

**Date:** 2026-12-13 · **Run by:** scheduled Claude Code session (weekly docs check, PandiO/knk-workspace#292)
**Window:** merges and direct commits from 2026-12-06 to 2026-12-13: the default branches, plus the code repos' `next` (under the current branch model the docs sub-issue and session start at the merge into `next`)
**Checked against:** knk-web-api `main` `75b84343` / `next` `bf83df05`, knk-web-app `main` `31a6896d` / `next` `8be9e24c`, knk-plugin `main` `2411d785` / `next` `06338d6a`; knk-workspace `main` `aaa2eecc` and `next` `e325fd00`

## 1. Summary

1. **Gaps found:** no new gap; nothing in the code repos merged this week. The three gaps first found on 2026-11-29
   are all still open; each got a third follow-up comment (#991, #987, #988). No new `documentation` issue was filed.
2. **Debt cap: exceeded, on both counts.** 34 `documentation` issues are open (the cap is five; none closed, none
   new for the second week running), and now all 34 are older than two weeks. The oldest are #293, #303, #304 and
   #316, at 33 days.
3. **Docs sessions started: none.** This run again had no `create_session` (and no `add_repo`), the fourth week in a
   row, so step 6 couldn't run. The prompts are in § 5.

## 2. Merges checked

No code repo has a merge or direct commit on `main` or on `next` in the window. The heads are the same as on
2026-12-06: the last merge into `main` is the overview map promotion of 2026-11-19, the last merges into `next` are
API #87 and plugin #127 of 2026-12-04 (checked last week). The knk-dev-db-seed repo wasn't touched by any merge, so it
wasn't attached.

### knk-workspace

| Date | Branch (PRs) | Change | Notes |
|---|---|---|---|
| 2026-12-07 | `main` direct commit `133bb38a` | Board row: retire `next`, one branch per feature (#1070) in review | Board only |
| 2026-12-07, 12-08 | `next` #1069, #1072 | Syncs of `main` into `next` | n/a |
| 2026-12-13 | `main` direct commit `aaa2eecc` | Board row for this check | n/a |

Open, not merged, so not checked yet: #1071 with knk-web-api#88, knk-plugin#129, knk-web-app#80 (retire `next`,
#1070), and knk-plugin#128 with knk-workspace#1064 (`/knk road status` to the console, #1063). Both PR sets carry their
CHANGELOG entry in the knk-workspace PR.

## 3. Gaps and issues

All three are carried over from 2026-11-29 (three weeks); each got a follow-up comment this run.

1. **#991** ([comment](https://github.com/PandiO/knk-workspace/issues/991#issuecomment-7677147056)): in the API and
   plugin `next` since 2026-11-22, but its CHANGELOG entry is still only in the open PR #993, and its board row still
   says In progress.
2. **#987** ([comment](https://github.com/PandiO/knk-workspace/issues/987#issuecomment-7677147223)): the six
   token-chain entries merged into `main` on 2026-11-27 still sit under "Unreleased — on feature branches, not
   merged", and the six closed link issues (#1019, #1020, #1021, #1024, #1026, #978) still carry `status:in-review`.
3. **#988** ([comment](https://github.com/PandiO/knk-workspace/issues/988#issuecomment-7677147404)): the plugin
   configuration reference § 2.1 row for `siege.weapons.enabled` still points at the feature branch
   `claude/siege-spot-region-988`; it is in `next` since `822eb39b`.

Still open from earlier weeks: **#998** (release v0.4 / plugin v0.3 CHANGELOG section) and **#630** (v0.1/v0.2
sections and § 2.1 markers). No session has worked on either.

## 4. Open `documentation` issues

34 are open, the same set as on 2026-11-29: none closed, none filed. No docs session worked on any of them this week
(the board and the 2026-12 sessions archive have no docs session row). "Filed only" means no docs session has worked
on the issue. Ages are counted to 2026-12-13; every issue is older than 14 days.

| Issue | Title (short) | Age (days) | Session |
|---|---|---|---|
| #1034 | form field settings reference, permission group API contract | 18 | filed only |
| #1010 | landmarks guides live check and screenshots | 21 | filed only (needs live server) |
| #998 | release v0.4 / plugin v0.3 docs | 21 | filed only |
| #974 | landmark and production area drawn regions | 21 | filed only |
| #972 | display stalls live check and screenshots | 22 | filed only (needs live server) |
| #931 | town logistics P9 at promotion | 22 | filed only (waits for promotion) |
| #925 | player harvesting P8 at promotion | 22 | filed only (waits for promotion) |
| #917 | item delivery P7 at promotion | 22 | filed only (waits for promotion) |
| #910 | siege shop guides live check | 22 | filed only (needs live server) |
| #905 | terminals P6 at promotion | 23 | filed only (waits for promotion) |
| #892 | transport P5 at promotion | 23 | filed only (waits for promotion) |
| #884 | yield areas P4 at promotion | 23 | filed only (waits for promotion) |
| #857 | overview map screenshots | 23 | filed only (needs the developer's shots) |
| #843 | production engine P3 at promotion | 24 | filed only (waits for promotion) |
| #832 | production world P2 at promotion | 24 | filed only (waits for promotion) |
| #728 | plugin-scenarios § 1 remaining scenarios | 25 | filed only |
| #727 | `npc.navigation` config.yml comments after C1/E1 | 25 | filed only |
| #660 | NPC Phase 4c verified status | 27 | filed only (waits for the developer's smoke tests) |
| #630 | CHANGELOG v0.1/v0.2 and release markers | 28 | filed only |
| #590 | NPC Phase 4b verified status | 28 | filed only (waits for the developer's tests) |
| #551 | Role permissions L5 essential docs | 28 | filed only |
| #475 | economy guides live check | 29 | filed only (needs live server) |
| #474 | ranks/chat and moderation guides live check | 29 | filed only (needs live server) |
| #473 | account and invitations screenshots | 29 | filed only (needs live server) |
| #472 | navigation and teleports in-game check | 29 | filed only (needs live server) |
| #453 | CHANGELOG entries alpha run 1 packages E, F, G, I | 30 | filed only |
| #443 | move knk-web-api `Prompts/*.md` into knk-workspace | 30 | filed only |
| #433 | header clean-up and local paths | 30 | filed only |
| #428 | CHANGELOG entry Siege gate approach on compass (#176) | 30 | filed only |
| #347 | staff web app guide, smoke-run corrections and screenshots | 31 | session (desk part done; live part open) |
| #316 | in-game commands reference live check | 33 | session (desk part done; live part open) |
| #304 | move component-repo docs into knk-workspace | 33 | session (`status:in-review`, waits for promotion) |
| #303 | deployment log and deploy tags | 33 | session (PR #446; waits for the developer) |
| #293 | player and admin guide coverage (umbrella) | 33 | session (umbrella; waits for #316) |

**Debt cap: exceeded.** 34 open against a cap of five, and all 34 older than two weeks. About half wait on something a
docs session can't do: a promotion of `next` (8 issues), a live server or screenshots (10), or the developer's tests
(2). A docs session can close these at the desk today: #428, #453, #433, #443, #551, #630, #998, #727, #728, #974,
#1034. The number hasn't moved in three weeks because no run of this check could start a session.

Note on #1070 (retire `next`, in review): once it merges, the eight "at promotion" issues (#832 to #931) and the
"in next" markers of #630, #988 and #998 need re-reading against the new model; some may close or change shape.

## 5. Docs sessions

The oldest desk-only issues no session works on are still #428 and #433 (30 days); #443 and #453 are the same age.
This run had no `create_session`, so **it started no sessions** and noted nothing on those issues. The filled prompts
(base branch per the current docs-session prompt; if #1070 has merged by then, use `main`):

```text
Docs session for PandiO/knk-workspace#428 (Docs: CHANGELOG entry for the Siege gate approach on the compass), the
documentation follow-up of PandiO/knk-workspace#176. The code is merged: knk-plugin main (merged 2026-10-26; see the
issue for the commits and PRs). Base for the docs branch: knk-workspace next. Do #453 (CHANGELOG entries for alpha
run 1 packages E, F, G, I) in the same pass if the session has room.

Follow the knk-docs-session skill (.claude/skills/knk-docs-session/SKILL.md) for setup, the docs, the merge and the
finish.
```

```text
Docs session for PandiO/knk-workspace#433 (Docs: remaining header clean-up and local paths in public docs), the
documentation follow-up of PandiO/knk-workspace#305. Docs only, no code merge. Base for the docs branch:
knk-workspace next.

Follow the knk-docs-session skill (.claude/skills/knk-docs-session/SKILL.md) for setup, the docs, the merge and the
finish.
```

After those, #630 and #998 make one session (release sections and markers), and so do #443 and #1034.

## 6. Notes for the routine

1. The prompt still names knk-web-api's default branch `master`; it is `main` since 2026-11-14.
2. `create_session` and `add_repo` were missing for the fourth week in a row (the repos were pre-cloned), so step 6
   can't run in this environment. Either give the routine those tools or move step 6 to the manager run, which
   already watches the debt cap.
3. When #1070 merges, step 2's "and `next`" and the docs-session base branch in this routine's prompt change with it.
