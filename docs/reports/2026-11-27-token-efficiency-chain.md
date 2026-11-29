# Token efficiency chain — progress report

**Status:** Running (2026-11-27) · **Last updated:** 2026-11-27 (L0–L5 merged; hand-over to coordinator 2)

**Issue:** [PandiO/knk-workspace#987](https://github.com/PandiO/knk-workspace/issues/987), links
[#1019](https://github.com/PandiO/knk-workspace/issues/1019) (L0),
[#1020](https://github.com/PandiO/knk-workspace/issues/1020) (L1),
[#1021](https://github.com/PandiO/knk-workspace/issues/1021) (L2),
[#1026](https://github.com/PandiO/knk-workspace/issues/1026) (L3),
[#1024](https://github.com/PandiO/knk-workspace/issues/1024) (L4),
[#978](https://github.com/PandiO/knk-workspace/issues/978) (L5),
[#1022](https://github.com/PandiO/knk-workspace/issues/1022) (L6),
[#1023](https://github.com/PandiO/knk-workspace/issues/1023) (L7),
[#1025](https://github.com/PandiO/knk-workspace/issues/1025) (L8).
**Charter:** [handoffs/TOKEN_EFFICIENCY_CHAIN.md](../ai-agents/handoffs/TOKEN_EFFICIENCY_CHAIN.md).
**Coordinators:** 1 `session_01R1w2UwgSEFGuuwruXHUJmM` (2026-11-27, L0–L5; handed over at the L1–L5 phase boundary, about 247k context) → 2 `session_01R1w2UuEXhepWcgm7ApQ7rs` (from 2026-11-27, L6–L8).

## 1. Waiting for the developer

1. L6 (#1022) changes the cloud environment's setup script: it needs your approval in the environment approval
   prompt when the link reaches that step.
2. For review in the digest (charter § 2.4): L5's optional audit was filed as #1043 (19 flagged web-app components).

## 2. Summary

| Link | Issue | Status | Branch heads | PR | CI | How started |
|---|---|---|---|---|---|---|
| L0 session token audit procedure | #1019 | Merged into `main` (#1037, `39525374`) and `next` (#1038 `db35f876`; sync #1040 `b2e454f8`) | `claude/token-audit-1019`: `f6dba762`; `claude/token-audit-1019-next`: `c91e7539` | [#1037](https://github.com/PandiO/knk-workspace/pull/1037) (`main`), [#1038](https://github.com/PandiO/knk-workspace/pull/1038) (`next`) | none (docs; Codex at usage limit, skipped) | create_session `session_01R1w2UuT7VcXg1qRF2cqKDV` (§ 3.3) |
| L1 slim the session board | #1020 | Merged into `main` (#1047 `a4270fc4`) and `next` (sync #1050 `7989f1ac`) | `claude/token-board-1020`: `e18c07cf` (base `main`) | [#1047](https://github.com/PandiO/knk-workspace/pull/1047) (`main`) | none (docs and script) | create_session `session_01R1w2Uv7GQxAnY971aP5hiH` (§ 3.6) |
| L2 lighter start-up reading | #1021 | Merged into `main` (#1046 `f334a3b0`) and `next` (sync #1051 `ecdcd157`) | `claude/token-startup-1021`: `dd96d440` (6 commits + 3 merges of `main`, last `a170fa6a`) | [#1046](https://github.com/PandiO/knk-workspace/pull/1046) (`main`) | none (docs) | create_session `session_01R1w2UtvxHHSbCHYZ2ZsheW` (§ 3.6) |
| L3 stop waking finished sessions | #1026 | Merged into `main` (#1041 `8ffae44e`) and `next` (sync #1042 `0c030da3`) | `claude/token-wakeups-1026`: `43d0efd1` (2 commits on `main`) | [#1041](https://github.com/PandiO/knk-workspace/pull/1041) (`main`) | none (docs) | create_session `session_01R1w2UuD4tw3yQ2N6mwMpQ9` (§ 3.6) |
| L4 coordinator hand-over, fewer wake-ups | #1024 | Merged into `main` (#1048 `a170fa6a`) and `next` (sync #1050 `7989f1ac`) | `claude/token-handover-1024`: `badec5dc` (1 commit on `main`) | [#1048](https://github.com/PandiO/knk-workspace/pull/1048) (`main`) | none (docs) | create_session `session_01R1w2UwgB6mB8qcMtKmYSwt` (§ 3.6) |
| L5 reuse catalogue | #978 | Merged into `main` (#1044 `cf429b7d`) and `next` (#1045 `248ca828`; sync #1049 `5cb2e69a`) | `claude/reuse-catalogue-978`: `be067817` (3 commits + merge of `main` `405c82e4`, base `main`); `claude/reuse-catalogue-978-next`: `a3096162` (1 commit on `next` `b2e454f8`) | [#1044](https://github.com/PandiO/knk-workspace/pull/1044) (`main`), [#1045](https://github.com/PandiO/knk-workspace/pull/1045) (`next`) | none (docs) | create_session `session_01R1w2UvxEiZju9gUZgBsVjt` (§ 3.6) |
| L6 fewer set-up turns | #1022 | In review (PR open) | `claude/token-setup-1022`: `2abfc3ce` (4 commits + merge of `main` `3bae8632`, base `main`) | [#1053](https://github.com/PandiO/knk-workspace/pull/1053) (`main`) | none (docs and script) | subagent of coordinator 2 (§ 3.15) |
| L7 one docs session per chain | #1023 | Not started (gate: L1–L5 merged) | — | — | — | — |
| L8 smoke-run session | #1025 | Not started (gate: L1–L5 merged) | — | — | — | — |

## 3. Coordinator decisions

1. **Rule set.** Chosen: the `next` branch model applies (`next` exists and carries merged chain work, among it this
   chain's plan, PandiO/knk-workspace#1027 merge `b15366fb`), with the charter's exception that every link changes
   agent workflow files and therefore branches from knk-workspace `main`, opens its PR into `main`, and I merge it
   into `main` and then `main` into `next` through a PR (skill § 7.10). The parts on feature-doc paths (L5's
   catalogue, L8's guide format, and any edit to the `next`-only evidence report) go into `next` in their own PR.
   Alternatives: (a) old rules, the developer merges everything — rejected, the charter and skill § 7.10 put these
   merges with the coordinator; (b) everything through `next` — rejected, "Branches" rule 11 keeps workflow files on
   `main` first.
2. **Overlap at first run.** Chosen: no overlap. Board read fresh from `origin/main` (`aa404246`) on 2026-11-27: no
   "In progress" row claims knk-workspace `.claude/`, `docs/ai-agents/`, `AGENTS.md`/`CLAUDE.md`, the board or the
   archive script (two old rows name component-repo `CLAUDE.md` files, which this chain does not touch).
   Alternatives: (a) treat those two rows as claims — rejected, other repos and finished work.
3. **Route for L0.** Chosen: `create_session` with knk-workspace as `source_url`; L0 needs no other repository, so
   no `add_repo` attach is at risk (skill § 4.1.4). Alternatives: (a) subagent — kept as the fallback.
4. **Binding documents live on `next` only.** The plan and the trial report are not on `main` (checked 2026-11-27).
   Chosen: link prompts tell links to read them from `origin/next`. Alternatives: (a) merge `next` into `main` first —
   rejected, never merge into trunk outside § 7.10.

5. **L0 check and merges (2026-11-27).** Chosen: merged #1037 into `main` and #1038 into `next` without a Codex review, because Codex replied at its usage limit on both PRs and every other § 6 check held (developer decision 2026-11-14; noted on both PRs). The `main` → `next` sync #1039 (head `main`) conflicted on the changelog's "Unreleased" list, which both sides add to; I closed it and merged `origin/next` into a sync branch `claude/token-sync-main-next-1019`, keeping both entries, and merged that as #1040. Alternatives: (a) wait for Codex — no date for the limit to lift, and the change is docs only; (b) resolve on `main` itself — would push a merge of `next` into the trunk.
6. **Route for L1, L2, L3, L5.** Chosen: `create_session` for all four, knk-workspace only. L5 reads the component repos, which are public, so it clones them read-only without `add_repo` (no attach for the classifier to refuse, skill § 4.1.4). Alternatives: (a) L5 as a subagent with the repos attached here — costs this coordinator context and needs no attach anyway.
7. **Shared files between the parallel links.** Chosen: each prompt lists every link's lines (L1 board and board-reading lines, L2 global split, descriptions and digest step, L3 watching steps, L5 design skill, one § 6 item, one global line). I merge in order of finish, and a later link merges `origin/main` in when its PR conflicts. L2 keeps the name `GLOBAL_AGENT_INSTRUCTIONS.md`, so the component pointers stay valid. Alternatives: (a) run them one at a time — the charter asks for parallel; (b) give L5's global line to L2 — couples two links.
8. **Acceptance items that need a later rerun** (L2's ≤ 15k, L3's ≤ 1 turn, L2's orientation-subagent trial). Chosen: the links measure what they can now, and I run the Phase 0 reruns on links that start after the merges (L6–L8 and the next chains), at the chain's end. Alternatives: (a) hold each link open until a rerun — it would block the chain on unrelated chains.
9. **L3 check and merge (2026-11-27).** Chosen: merged #1041 into `main` without a Codex review (usage limit again, noted on the PR), all other § 6 checks held; synced through branch `claude/token-sync-main-next-1026` (#1042, no conflict). L4's gate (L0 and L3 merged) checked with `rev-list` counts 0, and L4 started. Alternatives: (a) wait for Codex — no date for the limit.
10. **L5 check and merge (2026-11-27).** Chosen: merged #1044 into `main` and #1045 into `next` without a Codex review (usage limit, noted on both PRs by the link), all other § 6 checks held; I added the missing house footer to #1044's body. Synced through `claude/token-sync-main-next-978` (#1049, no conflict). Told L2 to keep L5's global line (item 6 of "Authority and freshness") and to merge `origin/main` in. The optional audit is follow-up #1043, for the developer's review in the digest (charter § 2.4). Alternatives: (a) send #1044 back for the footer — a body edit, not a change.
11. **L1 and L4 checks and merges (2026-11-27).** Chosen: merged #1047, then #1048, into `main` without a Codex review (usage limit, noted on both PRs); all other § 6 checks held, archive script tests 25/25. Both branches were behind `main`; I merged `origin/main` into each myself (§ 7.3, mechanical): the changelog kept both entries, the board kept L1's slimmed version plus this chain's row status (the only change `main` made there). One sync for both, #1050. Told L2 to merge `origin/main` in. Alternatives: (a) send both back to their links for the base merge — two wake-ups for a mechanical change.
12. **Coordinator hand-over (charter § 3.1, L4's new § 3.8).** Chosen: hand over to a fresh coordinator at the phase boundary once L2 is merged (end of the L1–L5 group), under L4's start-note steps. Alternatives: (a) hand over now with L2 running — § 3.8 allows it, but the boundary is one link away and the start note would carry a running link; (b) carry on to the end of the chain — against the charter.
13. **L2 check and merge (2026-11-27).** Chosen: merged #1046 into `main` without a Codex review (usage limit, noted on the PR) after checking the three linked anchors, L5's kept line and the rule mapping in the PR body; L2 had merged `origin/main` (with L1 and L4) in itself. Synced as #1051. Alternatives: none needed.
14. **Hand-over to coordinator 2 (2026-11-27).** Chosen: hand over now, at the phase boundary after the L1–L5 group (L4's § 3.8.1, charter § 3.1), with about 247k context and nothing running. Steps of § 3.9: record updated (this commit), start note written, my check-in cancelled (no PR subscriptions held), `create_session` `session_01R1w2UuEXhepWcgm7ApQ7rs`, no running links to tell, named here, on the board and on #987. Alternatives: (a) start L6 first and hand over later — § 3.8.1 says the next group is started by the fresh coordinator.
15. **Route for L6 (coordinator 2, 2026-11-27).** Chosen: a subagent of this coordinator (skill § 4.1.2, variant B), because L6 runs its script with push dry runs on all three component repos, and a link that needs two or more repositories besides knk-workspace goes the subagent route from the start (§ 4.1.4.2). The environment change is proposed from this session, where the developer sees the approval prompt. Orientation subagent trial: off for L6, because the audit measures a link per session and a subagent's turns live in the coordinator's session. The trial moves to L7 and L8, measured against links of the next chain. Alternatives: (a) `create_session` with three `add_repo` attaches — the Auto-mode classifier refused one such attach before (#511); (b) clone the public component repos read-only — the script's dry runs need push access.
16. **Charter "Hand-over points" line.** Added as L4's note 1 suggested: after L0; after L1–L5; after L6–L8. Alternatives: (a) leave it implicit in "Order and parallelism" — the start-note and § 3.8 read the field.

## 4. Link blocks

_(Each link appends its block here when it finishes.)_

### 4.0 L0 — Session token audit procedure (#1019)

1. **Scope done.**
    1. knk-workspace `main` branch: new `docs/ai-agents/session-token-audit.md`, the § 1b recipe as six steps (accounting fields from result events, transcript walk, reading buckets, read before the first edit, edit fields, result row). It adds Edit-tool vs Bash edits, output tokens per edit, idle vs rework wake-ups and restarts, and records the § 1b and Phase 8 reference plus a second reference from this rerun. Changelog entry under Unreleased.
    2. knk-workspace `next` branch: new dated report `docs/reports/2026-11-27-session-token-audit.md` with the rerun on landmark-domain L1 #983, L2 #984 and L4 #986 (acceptance items 1 and 2).
2. **Commits and heads.** knk-workspace `claude/token-audit-1019` at `f6dba762` (4 commits, base `main`); `claude/token-audit-1019-next` at `c91e7539` (1 commit, base `next`).
3. **PRs.** [#1037](https://github.com/PandiO/knk-workspace/pull/1037) into `main` (`Closes #1019`), [#1038](https://github.com/PandiO/knk-workspace/pull/1038) into `next` (`Part of #1019`). Not merged.
4. **Tests, baseline → result.**
    1. knk-workspace: docs only. The links resolve on `next`; the procedure's links to the plan, the trial report and the new report are `next`-only paths, so they resolve on `main` after the `main` → `next` → trunk round.
    2. Rerun medians (3 links): $15.38, 187 turns (160 requests), 88k → 388k context, 40.9M re-read, 21k instructions, 74k code, 51k read before the first edit at turn 45, edits 2 Edit tool / 29 Bash, 4.9k / 1.1k output tokens per edit, idle wake-ups after done 2. Every § 1b field was reproduced. Baseline (§ 1b): $17.85, 193 turns, 87k → 494k, 57M, 36k, 73k, 74k at turn 50.
    3. Cost of the run (acceptance item 3): 365k subagent tokens (about 122k per link, twice the plan's 60k estimate) plus about 12k in this session.
    4. Known reds: none.
5. **Decisions (DESIGN § 4.3).**
    1. *Where the numbers go.* Chosen: a new dated report on `next` in its own branch and PR (prompt § 1 item 3 option), because reports are never overwritten and the plan allows a new dated report. Alternatives: (a) append to trial report § 1b on `next` — rewrites a closed, dated report.
    2. *Sessions measured.* Chosen: landmark-domain L1, L2 and L4 (2026-11-22), the most recent finished single-session implementation links. Alternatives: (a) siege shop links — older; (b) landmark L3 — split over two sessions by a network block; (c) six links — the issue asks for 3 and cost had to stay low.
    3. *Baseline for later links.* Chosen: compare each phase with both § 1b and this rerun, because the 2026-11-22 bucket boundaries were never written down and instructions read already differ (21k vs 36k) before any phase. Alternatives: (a) § 1b only — mixes a definition change with the phase effect; (b) replace § 1b — plan § 2 says revise targets, not measurements.
    4. *Output tokens per edit.* Chosen: allocation by visible characters, thinking left out, because the transcript's per-message `output_tokens` is a streaming snapshot. Alternatives: (a) read `stream_event` pages for exact usage — several times the pages; (b) share thinking by `thinking_duration_ms` — not reliably present.
    5. *Fixes from the rerun went into the procedure before the PR* (turns vs requests, restart detection, paging, worktree edits, bucket gaps, idle vs rework). Alternatives: (a) ship the first draft and file a follow-up — later links would measure with a known-wrong step.
6. **Out of scope, noted.** Plan § 4: code reading was about 25 % of re-reads in L4 by the rough § 1b estimate (median 22 %), right at the reopen line for #977. Reported here for the coordinator; no reopen proposed on one link.
7. **Blockers.** None.
8. **At merge / what the developer must do.** Nothing beyond merging #1037 into `main` (then `main` → `next`) and #1038 into `next`.
9. **Notes for later links.**
    1. Measure with `docs/ai-agents/session-token-audit.md`, one subagent per session, in parallel. Budget about 120k tokens per implementation link for the full recipe; step 1 alone (cost, turns, context, wake-ups) is about 6–8k per session and needs no subagent.
    2. Compare against both references in the procedure's § 4. Without a phase merged, three links already spread from $8 to $23, so use at least 3 links that started after your phase merged into `main`.
    3. L3 (Phase 4) target: count only **idle** wake-ups after the hand-over. L1's 8 post-hand-over results were mostly rework (base merges, conflicts).
    4. L4 (Phase 8): restarts (`process_turn_index` 0) rebuild the cache; L4 #986 paid $2.66 for one.

### 4.1 L1 — Slim the session board (#1020)

1. **Scope done.**
    1. `docs/ACTIVE_SESSIONS.md`: 86,163 → 11,139 bytes, about 20.7k → 2.7k tokens (bytes scaled by the plan's 86 KB = 20.7k ratio). The "In progress" table as the skills now read it: 9,474 bytes, about 2.3k tokens. 10 finished rows moved verbatim to `reports/sessions-archive/2026-11.md` with `--move`; the 29 others cut to one line of at most 400 characters (dates unchanged); "How to use" shortened.
    2. `scripts/sessions-archive/archive_sessions.py`: `--flag` (rows whose linked knk-workspace issues are all closed, via `--closed` or `--gh`; status saying merged/done/closed/deployed/installed with no in review/waiting/running/paused/blocked; rows over 400 characters or multi-line; `--board -` reads stdin) and `--move <lines>` (verbatim into the current month's file, same line check). Archive README rule 6.
    3. Skills: `knk-link` § 1.2, `knk-coordinator` § 2.1, `knk-design` step 2 read only the "In progress" table: `git show origin/main:docs/ACTIVE_SESSIONS.md | awk '/^## /{p=/^## In progress/} p'`. `knk-manager` § 7.1: `--flag --gh`, then `--move`, every run.
    4. `docs/CHANGELOG.md` Unreleased entry.
2. **Commits and heads.** knk-workspace `claude/token-board-1020` at `e18c07cf` (5 commits + 2 merges of `origin/main`, base `main`).
3. **PRs.** [#1047](https://github.com/PandiO/knk-workspace/pull/1047) into `main` (`Closes #1020`). Not merged.
4. **Tests, baseline → result.**
    1. `python3 -m unittest discover -s scripts/sessions-archive`: 15 → 25 passed (10 new).
    2. `--flag --gh` on the new board: no rows flagged; `--check`: 0 waiting; report links on the board resolve.
    3. Acceptance 1 (board ≤ 4k tokens) met on the branch; holds on `main` after the merge. The plan's ~6 % re-read saving needs a Phase 0 rerun on links started after the merge: the coordinator's, at the chain's end.
    4. Known reds: none.
5. **Decisions (DESIGN § 4.3).**
    1. *Finished-row rule.* Chosen: archive a row when every issue it names as its own is closed, or its status says merged/deployed/installed/done with nothing left for the developer, or a later row or merged branch supersedes it; keep every row that is running, paused, blocked or in review (merged but waiting for the developer's test), per the coordinator's note. Archived: web app chain 1 (#177 closed, superseded by chains 2–3), chain 2 (its open #184 now closed), #231 (closed), seed update (fast-forwarded to `main`), NAS Stage B (installed), startup seeders (merged and deployed), closed-alpha NAS continuation (merged and superseded by Phase 4), closed-alpha readiness (branch merged in `d51dd659`), the example row, legacy menu mining (spec on `main`). Alternatives: (a) archive every row whose issues are closed only: almost none, since issues close at promotion; (b) also archive old "In review" rows from October: against the coordinator's note.
    2. *Archive month.* Chosen: rows moved from "In progress" go to the month they were found finished (`--today`), here 2026-11.md as the prompt says, because the finish day is unknown. Alternatives: (a) month of "Last updated" (2026-09/10 files): the plan's reading, but contradicts the prompt.
    3. *Long text of kept rows.* Chosen: cut to one line without copying the old text anywhere; the detail is in the linked issues and reports and in git history. Alternatives: (a) archive a snapshot of each long row: doubles the archive and mixes live rows into it.
    4. *Issue state source.* Chosen: `--closed N,N` and `--gh` (open issues through the search API; an issue not open counts as closed); stdlib only, no token handling. Alternatives: (a) GitHub MCP from the script: not callable from Python; (b) REST per issue: one call per row.
    5. *Text flag scope.* Chosen: the Status cell and bold spans of the Feature cell only, with "in review/waiting/..." as a veto, so coordinator rows that list merged links are not flagged. Alternatives: (a) whole row: flags nearly every chain row.
    6. *Read command.* Chosen: an `awk` one-liner on `git show origin/main:...`, needing no checkout of the script (prompt § 2a.3). Alternatives: (a) a script mode: needs a checkout at the right commit; (b) `sed -n '/^## In progress/,/^## /p'`: also prints the next heading.
    7. *Row cap.* Chosen: 400 characters (`--max-row`), enough for issue, branch, repos, owner and status. Alternatives: (a) 300: forced dropping report links on chain rows.
6. **Out of scope, noted.**
    1. `knk-docs-session` § 1 and `knk-digest` § 3 still read the whole board; with the board at 11 KB this costs little. L3's/L7's files; not changed here.
    2. Board conflicts are likely at merge, since other sessions keep editing their rows: keep `main`'s new or changed rows, shortened to one line.
7. **Blockers.** None.
8. **What the developer must do.** Nothing beyond the coordinator's merge of #1047 into `main` and `main` → `next`.
9. **Notes for later links.**
    1. The manager run now flags and moves board rows daily (`--flag --gh`, then `--move`); rows over 400 characters show up in its output.
    2. L2: `knk-link` § 1.2's board line changed (the `awk` command); merge both sides.

### 4.3 L3 — Stop waking finished sessions (#1026)

1. **Scope done.**
    1. `knk-link` § 3.4 (don't wait for a late Codex review) and new § 3.8: at the hand-over, unsubscribe from every PR (also when never subscribed), cancel `send_later` check-ins, stop; rework comes from the coordinator by `send_message`; a stray notification gets no work and no reply.
    2. `knk-coordinator` new § 3.5 (subscribe to a handed-over link's PRs; old step 5 is now 6), new § 5.4 (hand Codex findings, base merges and conflicts back with `send_message`, or `SendMessage` to a subagent), § 6.10 (points to § 5.4), new § 7.11 (unsubscribe in the merge turn). Check-in cadence untouched, left to L4.
    3. `knk-docs-session` § 3.2 item 5 (unsubscribe and cancel check-ins in the merge turn) and § 4.4 (none left before the final message; same rule for one-off sessions that merge their own PR).
    4. `docs/CHANGELOG.md` Unreleased entry.
2. **Commits and heads.** knk-workspace `claude/token-wakeups-1026` at `43d0efd1` (2 commits, base `main`).
3. **PRs.** [#1041](https://github.com/PandiO/knk-workspace/pull/1041) into `main` (`Closes #1026`). Not merged.
4. **Tests, baseline → result.**
    1. Docs only, no CI. Section references added resolve inside the files.
    2. Measured now: the three skills grow by about 300 (link), 340 (coordinator) and 200 (docs session) tokens (characters / 4).
    3. Acceptance (≤ 1 idle turn after the work is done per link and docs session) needs a Phase 0 rerun on sessions started after this merge: the coordinator's, at the chain's end.
    4. Known reds: none.
5. **Decisions (DESIGN § 4.3).**
    1. *Unsubscribe unconditionally.* Chosen: the link and docs session call `unsubscribe_pr_activity` even when they never subscribed, because the platform can subscribe a session that opens a PR and the call is idempotent. Alternatives: (a) only when subscribed — the session can't always tell.
    2. *Order of the hand-over.* Chosen: the link unsubscribes before its final message, the coordinator subscribes when it reads that message, because a PR's events reach one session at a time. Alternatives: (a) coordinator subscribes when the PR opens — its call would succeed but deliver nothing while the link holds the PR.
    3. *Late Codex reviews.* Chosen: the link handles reviews already in at its hand-over and doesn't stay on for one that hasn't come; the coordinator sends later findings back. Alternatives: (a) link waits with check-ins — exactly the idle wake-ups Phase 4 removes.
    4. *One-off sessions.* Chosen: one sentence in `knk-docs-session` § 4.4, since one-off sessions have no skill and the global instructions are L2's file in this round. Alternatives: (a) a global line — collides with L2's split; left as a note below.
    5. *Measurement.* Chosen: token growth of the changed skills now, the rerun left to the coordinator (prompt § 1.5). Alternatives: (a) none possible inside the link.
6. **Blockers.** None.
7. **What the developer must do.** Nothing beyond the coordinator's merge of #1041 into `main` and `main` → `next`.
8. **Notes for later links.**
    1. L4: the coordinator now holds the PR subscriptions of handed-over links (§ 3.5, § 5.4, § 7.11); batch those PR events with your check-ins.
    2. L2 / L7: if one-off sessions get a rule in the global instructions, add "unsubscribe and cancel `send_later` in the merge turn" there too.

### 4.5 L5 — Reuse catalogue and reuse check (#978)

1. **Scope done.**
    1. knk-workspace `next` branch: new `docs/architecture/reusable-systems.md` (about 1,040 words), one short section per system: FormWizard and FormConfiguration; DisplayConfiguration, DisplayWizard and ObjectDashboard; RelationPicker, lookups, M2M editor and child forms; validation, step conditions and reusable steps; world tasks with WorldGuard regions; plugin and web app building blocks. Each: what it is for, required when, exception when, entry points per repo, current specs. Linked from `system-overview.md` § 5.
    2. knk-workspace `main` branch: `knk-design` § 2.4 (required read step) and § 4.8 (required Reuse section, opt-out is a decision log row); DESIGN template new § 4 "Reuse" (later sections renumbered 5–13); `knk-coordinator` § 6.12 (reuse check); one pointer each in `knk-link` § 2.6, `knk-api-endpoint`, `knk-entity-scaffold`, `knk-plugin-command`; global instructions "Authority and freshness" item 6; changelog entry.
    3. Audit (optional item 5): not done in the link; follow-up [#1043](https://github.com/PandiO/knk-workspace/issues/1043) (`improvement`, `tier:1`, sub-issue of #978) with the heuristic, the sorting rules and `RoadProfilesCard.tsx` as the confirmed first case. For the digest (charter § 2.4).
2. **Commits and heads.** `claude/reuse-catalogue-978` at `be067817` (base `main`, `origin/main` `405c82e4` merged in, one CHANGELOG conflict kept both sides); `claude/reuse-catalogue-978-next` at `a3096162` (base `next` `b2e454f8`).
3. **PRs.** [#1044](https://github.com/PandiO/knk-workspace/pull/1044) into `main` (`Closes #978`), [#1045](https://github.com/PandiO/knk-workspace/pull/1045) into `next` (`Part of #978`). Not merged. The `main` files link to a page that exists only on `next` until #1045 merges and `next` is promoted.
4. **Tests, baseline → result.**
    1. knk-workspace: docs only. Every relative link on the new page resolves on `next`; the pointers on `main` resolve once the page is there.
    2. Entry points checked against `next`: knk-web-app `8be9e24`, knk-web-api `e06fd5c`, knk-plugin `2c5d584` (read-only clones, nothing changed).
    3. Measurement now: the catalogue is about 1,040 words (roughly 1.5k tokens) against about 65k words in the form, validation and world-task specs it points into. The plan § 2 target (new specs with a Reuse section: 0 % → 100 %) can only be counted on specs written after #1044 merges; that count, and any Phase 0 rerun, is the coordinator's at the chain's end.
    4. Codex: at its usage limit on both PRs; finished without its review (developer decision 2026-11-14), noted on each PR.
    5. Known reds: none.
5. **Decisions (DESIGN § 4.3).**
    1. *Reuse section place in the template.* Chosen: its own § 4 after "Current state", visible and countable for the plan § 2 target. Alternatives: (a) a sub-item of § 3: easy to skip; (b) at the end: read after the design is shaped.
    2. *Which PR closes #978.* Chosen: #1044 into `main`, because only a merge into the default branch auto-closes. Alternatives: (a) #1045 into `next`: would not close on merge.
    3. *Audit.* Chosen: follow-up #1043, to keep the link's cost moderate (prompt § 2a.3); the 19-file list needs history the read-only depth-1 clones don't have. Alternatives: (a) audit in the link with full clones and a subagent: roughly 80–120k more tokens.
    4. *Measurement.* Chosen: report the catalogue's size now and leave the Reuse-section count and rerun to the coordinator (prompt § 1.5). Alternatives: (a) count the specs now: none is written after the change yet.
    5. *Relations rule.* Chosen: the catalogue says to store relations as a foreign key or join, not a JSON id list, from #978's roads finding. Alternatives: (a) leave it out: the roads case would still pass the check.
6. **Out of scope, noted.**
    1. There is no general auto-fill in the form system: only the ItemScan cross-field fill inside `FormWizard.tsx` (`applyItemScanResult`). The catalogue says so; no issue filed, as nobody has asked for one.
    2. Several specs under `form-validation/` and `world-tasks/` read as phase reports or "Historical"; the catalogue names the current ones only. Tidying them is #1023/docs work, not this link.
7. **Blockers.** None.
8. **At merge / what the developer must do.** Nothing beyond the merges: #1044 into `main` (then `main` → `next`) and #1045 into `next`. Review #1043 in the digest. L2: keep `GLOBAL_AGENT_INSTRUCTIONS.md` "Authority and freshness" item 6 in the core file if #1044 merges first.
9. **Notes for later links.**
    1. Design sessions after the merge must fill the template's § 4 "Reuse"; the coordinator's § 6.12 checks links against `docs/architecture/reusable-systems.md`.
    2. Template sections moved by one: "Open questions" is now § 13, "Phases" § 12.

### 4.4 L4 — Coordinator hand-over and fewer wake-ups (#1024)

1. **Scope done.**
    1. `knk-coordinator` § 3.4 (one pending check-in, or none), new § 3.7 (read own context at every wake-up: `get_session` for the id, `list_events` `kinds ["result"]` limit 20, last `usage.iterations` entry), § 3.8 (when: phase boundary from the charter's "Hand-over points", above 300k at the next quiet moment, a wake-up after > 1 h idle above ~200k; quiet = no merge half done, no answer owed, no subagent link running), § 3.9 (the seven hand-over steps), § 3.10 (start of a fresh coordinator).
    2. § 5.3 and new § 5.5 (timing: one pending check-in for the chain, about 50 min apart while any link runs, none while nothing runs; `ReadNotifications` until 0 and everything in one turn; context check at the same wake-up). § 7.12 (finish the boundary merge, its CI, `main` → `next`, unsubscribe and report before handing over).
    3. New `start-note.md` (permissions block verbatim, chain, charter and report paths, rule set, running links with session ids, PR subscriptions and check-in to take over, owed answers, next gate and hand-over point, old session id). `charter-template.md`: "Hand-over points" under "Order and parallelism". `report-template.md`: "Coordinators" header line. § 1.2 lists the new template. `docs/CHANGELOG.md` Unreleased entry.
2. **Commits and heads.** knk-workspace `claude/token-handover-1024` at `badec5dc` (1 commit, base `main` at `405c82e4`).
3. **PRs.** [#1048](https://github.com/PandiO/knk-workspace/pull/1048) into `main` (`Closes #1024`). Not merged.
4. **Tests, baseline → result.**
    1. Docs only, no CI. The section references added resolve inside the file; `start-note.md` link resolves.
    2. Measured now: `knk-coordinator` SKILL grows by about 1.6k tokens (characters / 4); `start-note.md` is about 650 tokens and is read only at a hand-over.
    3. Acceptance (next chain's coordinators ≤ 300k, cost per chain about −50 %) needs a Phase 0 rerun (session token audit step 1) on coordinators started after this merge: the coordinator's, at the chain's end.
    4. Known reds: none.
5. **Decisions (DESIGN § 4.3).**
    1. *One check-in per chain, not per link.* Chosen: a single pending `send_later` that checks every running link, because the target is fewer idle wake-ups and one wake-up re-reads the context once whatever it checks; it matches what the coordinator already runs. Alternatives: (a) one per active link, as the plan's wording — N wake-ups an hour with N links, each re-reading the whole context.
    2. *Cadence about 50 minutes.* Chosen: under the one-hour cache lifetime, so the cache stays warm while links run. Alternatives: (a) 45–60 min as before — 60 can miss the cache; (b) longer — every wake-up pays the rebuild ($4.50–6 at Phase 8 sizes).
    3. *Phase boundary definition.* Chosen: a new charter field "Hand-over points", defaulting to the end of each group in "Order and parallelism", because chains differ and the coordinator reading mid-chain needs a rule it can apply to an existing charter. Alternatives: (a) after every link — a fresh start each link costs more than it saves for small links; (b) the ceiling only — loses the planned boundary hand-over.
    4. *Context measurement.* Chosen: own result events via `list_events` (audit step 1), because `get_session` reports no context size. Alternatives: (a) estimate from turns — not checkable against 300k.
    5. *No hand-over with a subagent link running.* Chosen: wait for it, because a subagent lives in the coordinator's session and cannot move. Alternatives: (a) rerun it under the new coordinator — loses its work.
    6. *Who tells the running links.* Chosen: the old coordinator, right after `create_session` returns the id, since it knows the links and the new one may not have started its first turn. Alternatives: (a) the new coordinator at its start — a link finishing in between would message the ended session (still covered: the old one forwards stray messages).
    7. *Start note as its own template file.* Chosen: `start-note.md` beside the other templates, read only at a hand-over, so the skill itself stays short. Alternatives: (a) inline in § 3 — about 650 tokens every coordinator reads at every start.
    8. *Order: unsubscribe before the new one subscribes.* Chosen as in L3's § 3.5 (one watcher per PR). Alternatives: (a) new subscribes first — its call would deliver nothing while the old one holds the PR.
6. **Out of scope, noted.** None. Touched only `knk-coordinator` § 1.2 (one line, template list), § 3, § 5, § 7 and its templates; not § 4.4, the board-reading lines, § 6 or the `description:` line.
7. **Blockers.** None.
8. **What the developer must do.** Nothing beyond the coordinator's merge of #1048 into `main` and `main` → `next`.
9. **Notes for later links.**
    1. Coordinator (charter § 3.1): after the merge, apply § 3.7–§ 3.9 at your next wake-up; this chain's hand-over points are the groups in charter § 2 (L0; L1–L5; L6–L8), so the first one is after L1–L5 merge, or earlier if your context is above 300k (it almost certainly is: hand over at the next quiet moment). Consider adding a "Hand-over points" line to the charter in that bookkeeping commit.
    2. L6–L8: none of you need to change your behaviour; reply to the coordinator id you were last told.

### 4.2 L2 — Lighter start-up reading (#1021)

1. **Scope done.**
    1. `docs/ai-agents/GLOBAL_AGENT_INSTRUCTIONS.md`: the same file name holds the core rules only. It is 15,688 characters, about 3.9k tokens (was 30,336, about 7.6k). The linked headings stay, and so do the numbers other files cite ("Branches" 1–11, "Testing" 1–5, "Shipping", "GitHub Issues" rule 3, "Parallel sessions" rule 1). Each decided rule points to `D<n>`.
    2. New `docs/ai-agents/decision-history.md`: D1–D13 hold the dated decisions with their reasons and the `add_repo` history, D14 records the split, and D15 holds the detail shortened out of the rules. The full old → new rule mapping is in the PR body.
    3. All 11 skill `description:` lines cut to their trigger phrases: 8,038 → 3,433 characters (about 2.0k → 0.9k tokens).
    4. `knk-coordinator` § 4.4: new item 6, the "Notes for later links" digest (≤ 2k tokens, in the link prompt, one line per note with its source block), and item 4 now reads the digest, not the earlier blocks. New item 7: the opt-in orientation subagent trial (how to switch it on, what to measure, the keep/drop rule).
    5. `knk-link` § 1.2: reads the digest and opens an earlier block only where a note points to it. New sub-item 1 is the trial step, run only on `Orientation subagent: on`.
    6. "Branches" rule 3: a session that merges its own PR unsubscribes and cancels its check-ins in the merge turn. This is L3's rule (knk-docs-session § 4.4), added as L3's note asked.
    7. `docs/CHANGELOG.md` Unreleased entry.
2. **Commits and heads.** knk-workspace `claude/token-startup-1021` at `dd96d440` (6 commits plus merges of `origin/main` `405c82e4`, `5cd56b0d` and `a170fa6a`, base `main`). The last merge keeps L1's In-progress-only board read beside the digest in `knk-link` § 1.2. The second merge keeps L5's reuse line in the core file as Authority item 6 (history D16).
3. **PRs.** [#1046](https://github.com/PandiO/knk-workspace/pull/1046) into `main` (`Closes #1021`). Not merged.
4. **Tests, baseline → result.**
    1. Docs only, no CI. Every relative link in both instruction files resolves. The three anchors linked from other files (`#github-issues-is-the-work-list`, `#branches-releases-and-risk-tiers`, `#shipping-a-change-documentation`) still exist.
    2. Measured now (characters / 4, calibrated on the old file's 7.6k): the core file about 3.9k against the "about 3k" aim, and the skill descriptions −1.1k in every session. A link's projected instruction reading is about 36k − 3.7k (global file) − about 8k (digest ≤ 2k instead of about 10k of earlier blocks) − 1.1k (descriptions) ≈ 23k, before L1's board cut.
    3. Acceptance 1 (≤ 15k per link) needs a Phase 0 rerun on links started after this merge. That rerun is the coordinator's, at the chain's end. Acceptance 2 (no rule lost): the mapping is in the PR body.
    4. Known reds: none.
5. **Decisions (DESIGN § 4.3).**
    1. *Core size.* Chosen: about 3.9k, not 3k, because cutting further would drop rules that agents act on every session (the merge checks, Codex handling, docs before merge), and the binding says rules keep their meaning. Alternatives: (a) move role-only rules (manager, release, alpha) into the history file — rejected, the history file should not hold rules agents have to find; (b) move them into the skills — outside L2's lines this round.
    2. *Pointer format.* Chosen: `[D<n>](decision-history.md#d<n>)` with explicit `<a id>` anchors, so pointers survive heading edits. Alternatives: (a) heading anchors — they break on rename; (b) inline dates — the bulk the split removes.
    3. *Shortened detail.* Chosen: history entry D15 keeps every detail cut from the rules (release inputs, ruleset check names, manager run order, alpha file names, docs-session fill-in), so nothing is lost. Alternatives: (a) rely on the skills and guides that repeat most of it — not all of it is repeated there.
    4. *Where the digest lives.* Chosen: the link prompt, made from the coordinator's running digest, because a charter digest needs a `main` commit per link and every later link would read all of it. Alternatives: (a) charter § "Notes for later links" — more commits, grows with the chain; (b) a scratch file only — links can't read the coordinator's scratchpad.
    5. *Orientation subagent.* Chosen: an opt-in step (prompt line `Orientation subagent: on`), with the measurement and the keep/drop rule in coordinator § 4.4.7, because it can't be tried inside this link (coordinator note 2a.4). Alternatives: (a) on by default — not measured; (b) left out — the plan asks for the trial.
    6. *Branches rule 3 line.* Chosen: add L3's unsubscribe step for self-merging sessions, as L3's note asked. It points to a rule that already exists. Alternatives: (a) leave it to L7 — the global file is L2's this round.
    7. *Descriptions.* Chosen: keep each "Use when…" sentence whole and drop the "Covers…" lists. Two small rewordings: knk-api-endpoint names "an access rule or rate limit" as triggers, and knk-entity-scaffold keeps "use knk-entity-scaffold" as the redirect. Alternatives: (a) also shorten trigger lists — risks missed loads (coordinator note 2a.3).
6. **Out of scope, noted.** None. No component `AGENTS.md`/`CLAUDE.md` pointer has to change (file name and anchors kept).
7. **Blockers.** None.
8. **What the developer must do.** Nothing beyond the coordinator's merge of #1046 into `main` and `main` → `next`.
9. **Notes for later links.**
    1. L5: if L5 merges first, its one global line goes into the core file; if L2 merges first, add it to the core file in the right section, with a `D<n>` entry in `decision-history.md` if it carries a decision.
    2. L7: "Shipping a change", at-merge item 3 (start a docs session right away) is in the core file, with its history in D13 and D15.8. Change both when the per-chain docs session lands.
    3. Any link adding a global rule: one line in the core file plus a dated `D<n>` entry in `decision-history.md`. Don't put dates or history in the core file.
    4. Orientation subagent trial: try it on two implementation links of L6–L8 (suggested: L6 and L8, which read the most skills). Switch it on with the prompt line in coordinator § 4.4.7 and measure against L7.

### 4.6 L6 — Fewer set-up turns (#1022)

1. **Scope done.**
    1. New `scripts/link-setup.sh` (knk-workspace): one run does a link's set-up for every repo named: attach check (clone present, `origin` is the PandiO repo, base fetchable), branch from `origin/<base>` (an existing branch is fast-forwarded from its remote, flagged when it differs, then `origin/<base>` is merged in, never rebased; a conflict is aborted and reported), `git push --dry-run`, the baseline tests, then one summary table. It never pushes, rebases or deletes. Flags: `--branch` (required), `--base` (default `next`), `--root`, `--worktree <dir>`, `--depth`, `--skip-tests`, `--parallel`, `--log-dir`. Exit 1 on a blocker (missing clone or wrong origin, dirty clone, merge conflict, failed push dry run), and a blocked repo gets no baseline; red tests are reported, not a blocker.
    2. `knk-link` § 1: items 4–8 become "run the script, read the summary" (item 4, with a by-hand fallback), status (5), toolchains installed by the environment's setup script (6), and the baseline table kept as the reference for what the script runs (7).
    3. Cloud environment setup-script draft (not in git; the coordinator proposes it): installs MySQL, .NET 8, JDK 25 and `dotnet-ef`, then warms the caches when the repo is in the session: `npx npm@11 ci` (knk-web-app), `dotnet restore knkwebapi_v2.sln` (knk-web-api), `./gradlew testClasses` with `--max-workers=2`, Gradle repository retries and 3 attempts (knk-plugin). A failed warm-up never stops the session.
    4. `docs/CHANGELOG.md` Unreleased entry.
2. **Commits and heads.** knk-workspace `claude/token-setup-1022` at `2abfc3ce` (4 commits plus a merge of `origin/main` `3bae8632`, base `main`).
3. **PRs.** [#1053](https://github.com/PandiO/knk-workspace/pull/1053) into `main` (`Closes #1022`). Not merged.
4. **Tests, baseline → result.**
    1. Baseline: docs and a new script on knk-workspace, no CI. `bash -n` ok.
    2. Full run on all four repos from `next`, worktrees, rc 0 in 424 s (setup 2–3 s per repo): knk-web-api build 85 s + test 92 s, 5345 passed / 0 failed / 131 skipped (MySQL unset); knk-web-app `npm ci` 15 s, `test:ci` 44 s, `tsc` 29 s, build 44 s, 2951 passed; knk-plugin build 106 s, 7719 passed / 0 failed / 20 skipped; knk-workspace docs only. Push dry runs ok everywhere.
    3. Edge cases: an unknown repo gives a MISSING row and exit 1; an existing branch is fast-forwarded from its remote and merged with the base (dry run only, nothing pushed, checked with `git ls-remote`); after the last change, `--base main --worktree --skip-tests` on knk-workspace alone: rc 0 in 3 s.
    4. Environment draft run in this container: exit 0 in 43 s with warm caches. A cold Gradle warm-up failed on Maven Central 429s, which led to the retry loop.
    5. Acceptance 1 (first edit by turn 25): owed: coordinator's Phase 0 rerun at the chain's end. Acceptance 2 (the script passes on a fresh session for all three component repos): met in this container on fresh worktrees from `next` (item 2); a check in a newly started session is still open. Acceptance 3 (environment approval): pending: the coordinator proposes it.
    6. Known reds: none.
5. **Decisions (DESIGN § 4.3).**
    1. *Default base `next`.* Chosen: `next`, the base of feature links once the branch model applies; agent workflow links pass `--base main`. Alternatives: (a) `main` by default — wrong for most feature links; (b) no default — one more thing every prompt must fill in.
    2. *Sequential by default.* Chosen: one repo after the other, `--parallel` opt-in, because on 4 cores the web app's Jest tests timed out under the parallel load. Alternatives: (a) parallel by default — faster but red for load reasons.
    3. *Existing branch.* Chosen: fast-forward only from its remote, then merge the base; a local branch that differs is flagged, not reset. Alternatives: (a) reset to the remote — could lose local work; (b) rebase — forbidden.
    4. *New branches without upstream.* Chosen: `--no-track`, so a plain `git push` cannot go to the base. Alternatives: (a) track `origin/<base>` — a stray push target.
    5. *Gradle 429s.* Chosen: longer Gradle repository retries plus one rebuild when the log shows 429 or a failed download. Alternatives: (a) no retry — cold caches fail the baseline; (b) a mirror — not configured.
    6. *No baseline for a blocked repo.* Chosen: skip it, because its branch is not the one the link works on. Alternatives: (a) run anyway — minutes spent on the wrong tree.
    7. *Cache warm-up in the environment's setup script, not in the link.* Chosen: the setup script, so each link starts with warm caches. Alternatives: (a) warm-up in the script — paid inside every link's turns.
6. **Out of scope, noted.** None. The environment change itself is the coordinator's to propose.
7. **Blockers.** None. Two earlier runs of this link were killed by container restarts; this third run picked up from the pushed branch and the saved run logs.
8. **What the developer must do.** Approve the cloud environment setup-script change in its approval prompt when the coordinator proposes it; nothing else beyond the coordinator's merge of #1053 into `main` and `main` → `next`.
9. **Notes for later links.**
    1. L7, L8 and later links: run `scripts/link-setup.sh --branch <branch> --base <base> --worktree <scratchpad>/<link> <repo>...` from a knk-workspace checkout (as a subagent, always `--worktree`) and copy its summary table into your block as the baseline; rerun with `--skip-tests` before the final push to merge the base again.
    2. Until #1053 merges, the script is only on `claude/token-setup-1022`; do the set-up by hand (`knk-link` § 1 on `main`).
    3. Plugin baselines on a cold cache can hit Maven Central 429s; the script retries once. A remaining 429 failure is an environment issue, not a red test.
    4. Coordinator: the Phase 0 rerun at the chain's end should check L7/L8's turn of first edit (≤ 25) for acceptance 1.
