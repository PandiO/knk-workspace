# Weekly docs drift check — 2026-12-27

**Date:** 2026-12-27 · **Run by:** scheduled Claude Code session (weekly docs check, PandiO/knk-workspace#292)
**Window:** merges and direct commits from 2026-12-20 to 2026-12-27, on the default branches and the code repos' `next`
**Checked against:** knk-web-api `main` `75b84343` / `next` `bf83df05`, knk-web-app `main` `31a6896d` / `next` `8be9e24c`, knk-plugin `main` `2411d785` / `next` `06338d6a`; knk-workspace `main` `fab99656` and `next` `2511233d`

## 1. Summary

1. **Gaps found:** no new gap; nothing was merged into any code repo this week. The three gaps first found on
   2026-11-29 (#991, #987, #988) are still open and each got a fifth comment. No new `documentation` issue was filed.
2. **Debt cap: exceeded, on both counts.** 34 `documentation` issues are open (cap five), all older than two weeks.
   The oldest are #293, #303, #304 and #316, at 47 days. None has been filed or closed in the last four weekly windows.
3. **Docs sessions started: none.** `create_session` and `add_repo` are again not available to this routine (sixth
   week in a row).

## 2. Merges checked

No code repo has a merge or direct commit on `main` or `next` in the window. knk-dev-db-seed wasn't touched.

| Date | Repo and branch | Change | Notes |
|---|---|---|---|
| 2026-12-21 | knk-workspace `main` `fab99656` | Sessions board: manager run | board only, no docs needed |
| 2026-12-21 | knk-workspace `next` #1074 (`2511233d`) | Sync of `main` into `next` | n/a |

With no merged feature or fix, there was nothing to check for steps 2a to 2d.

## 3. Gaps and issues

Carried over from 2026-11-29:

1. **#991:** no CHANGELOG entry on `main` or `next`; it is only in the open PR #993. The code has been in `next` since
   2026-11-22.
2. **#987:** the token-chain CHANGELOG entries are still under "Unreleased — on feature branches, not merged"; #1019,
   #1020, #1021, #1024, #1026 and #978 are closed but still `status:in-review`.
3. **#988:** the `siege.weapons.enabled` row in the plugin configuration reference § 2.1 (on `next`) still names
   `claude/siege-spot-region-988`.

#998 and #630 (release sections in the CHANGELOG) are also still open, with no session.

Seen in passing, for the manager run: the board rows for #1058 and #1055/#1056 still say "not merged", although
knk-plugin#127, knk-web-api#87 and knk-workspace#1057 and #1059 are merged.

## 4. Open `documentation` issues

34 open, the same set as on 2026-12-20. No docs session worked on any this week. Ages are counted to 2026-12-27.

| Issue | Title (short) | Age (days) | Session |
|---|---|---|---|
| #1034 | form field settings reference, permission group API contract | 32 | filed only |
| #1010 | landmarks guides live check and screenshots | 35 | filed only (needs live server) |
| #998 | release v0.4 / plugin v0.3 docs | 35 | filed only |
| #974 | landmark and production area drawn regions | 35 | filed only |
| #972 | display stalls live check and screenshots | 36 | filed only (needs live server) |
| #931 | town logistics P9 at promotion | 36 | filed only (waits for promotion) |
| #925 | player harvesting P8 at promotion | 36 | filed only (waits for promotion) |
| #917 | item delivery P7 at promotion | 36 | filed only (waits for promotion) |
| #910 | siege shop guides live check | 36 | filed only (needs live server) |
| #905 | terminals P6 at promotion | 37 | filed only (waits for promotion) |
| #892 | transport P5 at promotion | 37 | filed only (waits for promotion) |
| #884 | yield areas P4 at promotion | 37 | filed only (waits for promotion) |
| #857 | overview map screenshots | 37 | filed only (needs the developer's shots) |
| #843 | production engine P3 at promotion | 38 | filed only (waits for promotion) |
| #832 | production world P2 at promotion | 38 | filed only (waits for promotion) |
| #728 | plugin-scenarios § 1 remaining scenarios | 39 | filed only |
| #727 | `npc.navigation` config.yml comments after C1/E1 | 39 | filed only |
| #660 | NPC Phase 4c verified status | 41 | filed only (waits for the developer's smoke tests) |
| #630 | CHANGELOG v0.1/v0.2 and release markers | 42 | filed only |
| #590 | NPC Phase 4b verified status | 42 | filed only (waits for the developer's tests) |
| #551 | Role permissions L5 essential docs | 42 | filed only |
| #475 | economy guides live check | 43 | filed only (needs live server) |
| #474 | ranks/chat and moderation guides live check | 43 | filed only (needs live server) |
| #473 | account and invitations screenshots | 43 | filed only (needs live server) |
| #472 | navigation and teleports in-game check | 43 | filed only (needs live server) |
| #453 | CHANGELOG entries alpha run 1 packages E, F, G, I | 44 | filed only |
| #443 | move knk-web-api `Prompts/*.md` into knk-workspace | 44 | filed only |
| #433 | header clean-up and local paths | 44 | filed only |
| #428 | CHANGELOG entry Siege gate approach on compass (#176) | 44 | filed only |
| #347 | staff web app guide, smoke-run corrections and screenshots | 45 | session (desk part done; live part open) |
| #316 | in-game commands reference live check | 47 | session (desk part done; live part open) |
| #304 | move component-repo docs into knk-workspace | 47 | session (`status:in-review`, waits for promotion) |
| #303 | deployment log and deploy tags | 47 | session (PR #446; waits for the developer) |
| #293 | player and admin guide coverage (umbrella) | 47 | session (umbrella; waits for #316) |

**Debt cap: exceeded.** 34 open against a cap of five, all older than two weeks. Desk-only issues a docs session can
close today: #428, #453, #433, #443, #551, #630, #998, #727, #728, #974, #1034.

## 5. Docs sessions

None started, and so nothing noted in the issues. The two oldest issues a session could finish at a desk are #428 and
#433; the filled prompts are in [2026-12-13 § 5](2026-12-13-weekly-docs-check.md#5-docs-sessions).

## 6. Notes for the routine

1. Give the routine `create_session` and `add_repo`, or move step 6 to the manager run, which already watches the cap.
2. The routine prompt still calls knk-web-api's default branch `master`; it is `main`.
3. Once #1070 merges, step 2's "and `next`" and the docs-session base branch change with it.
