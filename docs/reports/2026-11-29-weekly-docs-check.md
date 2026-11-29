# Weekly docs drift check — 2026-11-29

**Date:** 2026-11-29 · **Run by:** scheduled Claude Code session (weekly docs check, PandiO/knk-workspace#292)
**Window:** merges and direct commits from 2026-11-22 to 2026-11-29: the default branches, plus the code repos' `next` (under the branch model the docs sub-issue and session start at the merge into `next`)
**Checked against:** knk-web-api `main` `75b84343` / `next` `e06fd5c0`, knk-web-app `main` `31a6896d` / `next` `8be9e24c`, knk-plugin `main` `2411d785` / `next` `2c5d5846`; knk-workspace `main` `6f602e2` and `next` `cc2c9bfe`

## 1. Summary

1. **Gaps found:** 3. Each is a comment on an existing issue; no new `documentation` issue was filed.
   - #991 (region kind at creation) is merged into `next` in the API and the plugin since 2026-11-22. Its CHANGELOG entry is still only in the open docs PR #993, and its board row still says In progress → comment on **#991**.
   - The token efficiency chain's links (#1019, #1020, #1021, #1024, #1026, #978) were merged into `main` on 2026-11-27. Their CHANGELOG entries still sit under "Unreleased — on feature branches, not merged", and the six closed issues still have `status:in-review` → comment on **#987**.
   - The plugin configuration reference § 2.1 row for `siege.weapons.enabled` still points at the feature branch `claude/siege-spot-region-988`. That change is in `next` since `822eb39b` → comment on **#988**.
2. **Debt cap: exceeded, on both counts.** 34 `documentation` issues are open (the cap is five), and 13 are older than two weeks. The oldest are #293, #303, #304 and #316, at 19 days.
3. **Docs sessions started: none.** This run again had no `create_session` (and no `add_repo`), so step 6 couldn't run. The prompts are in § 5.

## 2. Merges checked

No code repo has a merge or direct commit on its default branch (`main`) in the window. The last one is the overview map promotion of 2026-11-19, which the 2026-11-22 check covered.

### Code repos, merges into `next`

| Date | Repos (PRs) | Change | Changelog (on `next`) | Config / settings / migrations | Issue / docs sub-issue | Register / guides index |
|---|---|---|---|---|---|---|
| 2026-11-22 | API #83, web app #77, plugin #124 | Siege weapon spots as WorldGuard regions (#988) | Entry with Admin steps OK | API `RegionQueries:Enabled` / `TimeoutSeconds`: production installation § 4.3 OK. Migration `DropSiegeWeaponSpotBounds`: § 5.3 item 21 OK. Plugin `config.yml`: the comment on `siege.weapons.enabled` changed, no key change. Config reference § 4 row OK, **§ 2.1 marker stale** → #988 | #988 open, `status:in-review` (it closes at promotion); docs #999 closed | Register and guides index rows (siege weapons admin) OK |
| 2026-11-22 | API #81, plugin #123 | Regions get the right kind at creation (#991) | **Gap:** no entry; it is only in the open PR #993 → #991 | none (no keys, no migration) | #991 open, `status:in-review`; no docs sub-issue needed | n/a (bug fix) |
| 2026-11-22 to 11-24 | API #82, #84, #85, #86; web app #78, #79; plugin #125, #126 | Landmarks as a Domain subtype chain #976 (#983, #952, #1003, #958) | Entries present (#976, #952, #1003, #958) | Migration `LandmarkAsDomain`: § 5.3 item 22 OK. No plugin `config.yml` change | Links open until promotion (as the branch model says); docs #1008 closed, #1010 open (live check and screenshots) | Register row and the guides index rows (landmarks admin, smoke test) OK |

#1003 changes the landmark form seed (v3/v4) in knk-dev-db-seed. This run had no `add_repo`, so the seed wasn't attached. The changelog and the #976 report describe the seed versions.

### knk-workspace `main`

| Date | PRs | Change | Changelog | Issue |
|---|---|---|---|---|
| 2026-11-27 | #1037 (#1019), #1041 (#1026), #1044 (#978), #1046 (#1021), #1047 (#1020), #1048 (#1024) | Token efficiency chain L0–L5 (#987): token audit, slim board, lighter start-up, hand-over, fewer wake-ups, reuse catalogue | Entries present with "Admin steps: none", **but still under "Unreleased — not merged"** → #987 | Issues closed; **`status:in-review` label left on** → #987 |
| 2026-11-22 to 11-27 | direct commits | Board, chain charters and reports, sessions archive | n/a | n/a |

## 3. Gaps and issues

1. **#991** (comment): merge the changelog PR #993 into knk-workspace `next` and update the board row.
2. **#987** (comment): move the six token-chain entries into a dated `## 2026-11-27` section and drop `status:in-review` from the closed link issues. This is for the coordinator at the end of the chain.
3. **#988** (comment): the plugin configuration reference § 2.1 marker for `siege.weapons.enabled` should say "in `next`" now, and "on trunk" at promotion.

Still open from last week: **#998** (release v0.4 / plugin v0.3 CHANGELOG section, § 5.3, release-tag table) and **#630** (v0.1/v0.2 sections and § 2.1 markers). No session has worked on either.

## 4. Open `documentation` issues

There are 34 open `documentation` issues (33 last week). #996 was closed this week, and #1010 and #1034 are new. In the table, "filed only" means no docs session has worked on the issue (going by the sessions board and the 2026-11 archive). Ages are counted to 2026-11-29.

| Issue | Title (short) | Age (days) | Session |
|---|---|---|---|
| #1034 | form field settings reference, permission group API contract (#852 leftovers) | 4 | filed only (filed by docs session #1033) |
| #1010 | landmarks guides live check and screenshots | 7 | filed only (needs live server) |
| #998 | release v0.4 / plugin v0.3 docs | 7 | filed only |
| #974 | landmark and production area drawn regions | 7 | filed only |
| #972 | display stalls live check and screenshots | 8 | filed only (needs live server) |
| #931 | town logistics P9 at promotion | 8 | filed only (waits for promotion) |
| #925 | player harvesting P8 at promotion | 8 | filed only (waits for promotion) |
| #917 | item delivery P7 at promotion | 8 | filed only (waits for promotion) |
| #910 | siege shop guides live check | 8 | filed only (needs live server) |
| #905 | terminals P6 at promotion | 9 | filed only (waits for promotion) |
| #892 | transport P5 at promotion | 9 | filed only (waits for promotion) |
| #884 | yield areas P4 at promotion | 9 | filed only (waits for promotion) |
| #857 | overview map screenshots | 9 | filed only (needs the developer's shots) |
| #843 | production engine P3 at promotion | 10 | filed only (waits for promotion) |
| #832 | production world P2 at promotion | 10 | filed only (waits for promotion) |
| #728 | plugin-scenarios § 1 remaining scenarios | 11 | filed only |
| #727 | `npc.navigation` config.yml comments after C1/E1 | 11 | filed only |
| #660 | NPC Phase 4c verified status | 13 | filed only (waits for the developer's smoke tests) |
| #630 | CHANGELOG v0.1/v0.2 and release markers | 14 | filed only |
| #590 | NPC Phase 4b verified status | **14** | filed only (waits for the developer's tests) |
| #551 | Role permissions L5 essential docs | **14** | filed only |
| #475 | economy guides live check | **15** | filed only (needs live server) |
| #474 | ranks/chat and moderation guides live check | **15** | filed only (needs live server) |
| #473 | account and invitations screenshots | **15** | filed only (needs live server) |
| #472 | navigation and teleports in-game check | **15** | filed only (needs live server) |
| #453 | CHANGELOG entries alpha run 1 packages E, F, G, I | **16** | filed only |
| #443 | move knk-web-api `Prompts/*.md` into knk-workspace | **16** | filed only |
| #433 | header clean-up and local paths | **16** | filed only |
| #428 | CHANGELOG entry Siege gate approach on compass (#176) | **16** | filed only |
| #347 | staff web app guide, smoke-run corrections and screenshots | **17** | session (desk part done; live part open) |
| #316 | in-game commands reference live check | **19** | session (desk part done; live part open) |
| #304 | move component-repo docs into knk-workspace | **19** | session (`status:in-review`, waits for promotion) |
| #303 | deployment log and deploy tags | **19** | session (PR #446; waits for the developer) |
| #293 | player and admin guide coverage (umbrella) | **19** | session (umbrella; waits for #316) |

Issues in bold are older than 14 days. #590 and #551 count as 14 days (they were opened on 2026-11-15) and pass the line tomorrow.

**Debt cap: exceeded.** 34 issues are open against a cap of five, and 13 are older than two weeks. About half wait on something a docs session can't do: a promotion of `next` (8 issues), a live server or screenshots (10), or the developer's tests (2). A docs session can close these at the desk today: #428, #453, #433, #443, #551, #630, #998, #727, #728, #974, #1034.

## 5. Docs sessions

Step 6 asks for docs sessions on at most two of the oldest issues that no session is working on. Those are #428 and #433 (16 days, filed only, desk only); #443 and #453 are the same age. This run's tools had no `create_session`, so **it started no sessions** and noted nothing on those issues. This is the second week in a row. The filled prompts for the developer, or a session that has `create_session`:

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

1. The prompt names knk-web-api's default branch `master`. It has been `main` since 2026-11-14 (`git fetch origin master` fails).
2. Code work now lands in `next` and reaches `main` only at promotion. Default-branch-only checks find nothing in weeks without a promotion, so this run also checked the merges into `next`. The routine prompt could say so.
3. `create_session` and `add_repo` were missing again, so step 6 and the seed check can't run in this environment.
