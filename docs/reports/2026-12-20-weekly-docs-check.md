# Weekly docs drift check — 2026-12-20

**Date:** 2026-12-20 · **Run by:** scheduled Claude Code session (weekly docs check, PandiO/knk-workspace#292)
**Window:** merges and direct commits from 2026-12-13 to 2026-12-20, on the default branches and the code repos' `next`
**Checked against:** knk-web-api `main` `75b84343` / `next` `bf83df05`, knk-web-app `main` `31a6896d` / `next` `8be9e24c`, knk-plugin `main` `2411d785` / `next` `06338d6a`; knk-workspace `main` `7256a814` and `next` `49c73233`

## 1. Summary

1. **Gaps found:** no new gap; nothing in the code repos merged this week. The three gaps first found on 2026-11-29
   are still open; each got a fourth follow-up comment (#991, #987, #988). No new `documentation` issue was filed.
2. **Debt cap: exceeded, on both counts.** 34 `documentation` issues are open (cap five; none closed, none new for
   the third week running) and all 34 are older than two weeks. The oldest are #293, #303, #304 and #316, at 40 days.
3. **Docs sessions started: none.** This run again had no `create_session` and no `add_repo`, the fifth week in a
   row. The filled prompts of 2026-12-13 § 5 still apply.

## 2. Merges checked

No code repo has a merge or direct commit on `main` or `next` in the window; the heads are unchanged from 2026-12-13
(last merge into `main`: the overview map promotion of 2026-11-19; last merges into `next`: API #87 and plugin #127 of
2026-12-04). knk-dev-db-seed wasn't touched, so it wasn't attached.

### knk-workspace

| Date | Branch (PRs) | Change | Notes |
|---|---|---|---|
| 2026-12-14 | `next` #1073 (`9b93130b`, `49c73233`) | Sync of `main` into `next` (last week's check) | n/a |

Still open and not merged, so not checked: #1071 with knk-web-api#88, knk-plugin#129, knk-web-app#80 (retire `next`,
#1070); knk-plugin#128 with #1064 (`/knk road status` to the console, #1063); #993 (#991); #964, #960, #959, #957
(NPC changelog PRs); #1053 (#1022); design PRs #609 and #553.

## 3. Gaps and issues

Carried over from 2026-11-29, each with a fourth comment this run:

1. **#991** ([comment](https://github.com/PandiO/knk-workspace/issues/991#issuecomment-7891469536)): CHANGELOG entry
   only in open PR #993; board row says In progress; code in `next` since 2026-11-22.
2. **#987** ([comment](https://github.com/PandiO/knk-workspace/issues/987#issuecomment-7891469706)): six token-chain
   entries merged on 2026-11-27 still under "Unreleased — on feature branches, not merged"; six closed link issues
   still `status:in-review`.
3. **#988** ([comment](https://github.com/PandiO/knk-workspace/issues/988#issuecomment-7891469853)): configuration
   reference § 2.1 row for `siege.weapons.enabled` still points at `claude/siege-spot-region-988`; in `next` since
   `822eb39b`.

Still open from earlier weeks: **#998** and **#630**, no session has worked on either.

## 4. Open `documentation` issues

34 open, the same set as on 2026-12-13: none closed, none filed, none updated since. No docs session worked on any
this week. Ages are counted to 2026-12-20; every issue is older than 14 days.

| Issue | Title (short) | Age (days) | Session |
|---|---|---|---|
| #1034 | form field settings reference, permission group API contract | 25 | filed only |
| #1010 | landmarks guides live check and screenshots | 28 | filed only (needs live server) |
| #998 | release v0.4 / plugin v0.3 docs | 28 | filed only |
| #974 | landmark and production area drawn regions | 28 | filed only |
| #972 | display stalls live check and screenshots | 29 | filed only (needs live server) |
| #931 | town logistics P9 at promotion | 29 | filed only (waits for promotion) |
| #925 | player harvesting P8 at promotion | 29 | filed only (waits for promotion) |
| #917 | item delivery P7 at promotion | 29 | filed only (waits for promotion) |
| #910 | siege shop guides live check | 29 | filed only (needs live server) |
| #905 | terminals P6 at promotion | 30 | filed only (waits for promotion) |
| #892 | transport P5 at promotion | 30 | filed only (waits for promotion) |
| #884 | yield areas P4 at promotion | 30 | filed only (waits for promotion) |
| #857 | overview map screenshots | 30 | filed only (needs the developer's shots) |
| #843 | production engine P3 at promotion | 31 | filed only (waits for promotion) |
| #832 | production world P2 at promotion | 31 | filed only (waits for promotion) |
| #728 | plugin-scenarios § 1 remaining scenarios | 32 | filed only |
| #727 | `npc.navigation` config.yml comments after C1/E1 | 32 | filed only |
| #660 | NPC Phase 4c verified status | 34 | filed only (waits for the developer's smoke tests) |
| #630 | CHANGELOG v0.1/v0.2 and release markers | 35 | filed only |
| #590 | NPC Phase 4b verified status | 35 | filed only (waits for the developer's tests) |
| #551 | Role permissions L5 essential docs | 35 | filed only |
| #475 | economy guides live check | 36 | filed only (needs live server) |
| #474 | ranks/chat and moderation guides live check | 36 | filed only (needs live server) |
| #473 | account and invitations screenshots | 36 | filed only (needs live server) |
| #472 | navigation and teleports in-game check | 36 | filed only (needs live server) |
| #453 | CHANGELOG entries alpha run 1 packages E, F, G, I | 37 | filed only |
| #443 | move knk-web-api `Prompts/*.md` into knk-workspace | 37 | filed only |
| #433 | header clean-up and local paths | 37 | filed only |
| #428 | CHANGELOG entry Siege gate approach on compass (#176) | 37 | filed only |
| #347 | staff web app guide, smoke-run corrections and screenshots | 38 | session (desk part done; live part open) |
| #316 | in-game commands reference live check | 40 | session (desk part done; live part open) |
| #304 | move component-repo docs into knk-workspace | 40 | session (`status:in-review`, waits for promotion) |
| #303 | deployment log and deploy tags | 40 | session (PR #446; waits for the developer) |
| #293 | player and admin guide coverage (umbrella) | 40 | session (umbrella; waits for #316) |


**Debt cap: exceeded.** 34 open against a cap of five, all older than two weeks. Desk-only issues a docs session
can close today: #428, #453, #433, #443, #551, #630, #998, #727, #728, #974, #1034. The count hasn't moved in four
weeks because no run of this check could start a session.

## 5. Docs sessions

None started: `create_session` and `add_repo` are not available to this routine. Nothing was noted on #428 or #433,
the oldest desk-only issues. Use the filled prompts in [2026-12-13 § 5](2026-12-13-weekly-docs-check.md#5-docs-sessions).

## 6. Notes for the routine

1. The routine prompt still calls knk-web-api's default branch `master`; it is `main`.
2. Give the routine `create_session` and `add_repo`, or move step 6 to the manager run, which already watches the cap.
3. Once #1070 merges, step 2's "and `next`" and the docs-session base branch change with it.
