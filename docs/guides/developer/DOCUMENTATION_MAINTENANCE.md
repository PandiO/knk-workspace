# Documentation maintenance and release notes

**Status:** Current · **Last updated:** 2026-12-07 (merge into `main` per feature, changelog fragments, PandiO/knk-workspace#1070); 2026-11-16 (the docs session follows the `knk-docs-session` skill, PandiO/knk-workspace#425)

This guide applies to features and fixes in `knk-workspace`, `knk-plugin`, `knk-web-api` and `knk-web-app`. Documentation is part of implementation. Keep user promises in sync with code and verification. See [the feature register](../../FEATURE_REGISTER.md) for current coverage and [the changelog](../../CHANGELOG.md) for shipped changes.

## Which document answers which question?

| Question | Canonical place | Update trigger |
|---|---|---|
| What game are we building? | [`docs/vision/vision.md`](../../vision/vision.md) | Owner changes product intent or priority; the root `docs/vision.md` copy currently lags the Siege status and should be reconciled or retired in a separate vision edit. |
| What exists in v1/v2/v3, and how sure are we? | [`docs/FEATURE_REGISTER.md`](../../FEATURE_REGISTER.md), backed by [legacy scans](../../specs/legacy/README.md) | New evidence, design decision, feature branch, merge, or live test. |
| How does a feature behave, and why? | `docs/specs/<feature>/DESIGN.md` or the feature's current spec and decision log | Behavior, data model, permission, API or dependency changes. |
| What remains and where was it implemented? | `docs/specs/<feature>/IMPLEMENTATION_PLAN.md`, GitHub issue, [ACTIVE_SESSIONS](../../ACTIVE_SESSIONS.md) | Every phase, pause, handoff and merge. Status must name branch/trunk and live-test state. |
| How do components communicate? | `docs/architecture/` and relevant API contracts in `docs/specs/api/` | Schema, API, events, integration and deployment contract changes. |
| How do developers build, configure, test and troubleshoot it? | `docs/guides/developer/`, feature-specific setup guide, root README in the affected repo | New dependency, migration, config, operational task or failure mode. |
| How do players and admins use it? | `docs/guides/users/` and feature guide (for example [Siege authoring](../authoring-a-siege-scenario.md)) | A command, permission, form, menu, economy rule or workflow changes. |
| What shipped? | [`docs/CHANGELOG.md`](../../CHANGELOG.md) | Merge to all required default branches; include follow-up correction on later merge. |
| What happened during an investigation? | Dated `docs/reports/` file | A new scan or audit; never silently rewrite a historical report. |

The `docs/specs/` layout is current. Multi-link work follows the project skills [`knk-coordinator`](../../../.claude/skills/knk-coordinator/SKILL.md) and [`knk-link`](../../../.claude/skills/knk-link/SKILL.md); the older phase template `AI_FEATURE_IMPLEMENTATION_WORKFLOW.md` with its `docs/features/` paths is [archived](../../archive/AI_FEATURE_IMPLEMENTATION_WORKFLOW.md) (2026-11-13, PandiO/knk-workspace#362). What CI runs on every push and how to mark a known failure: [CI](ci.md).

## Feature lifecycle

1. **Before implementation:** check [ACTIVE_SESSIONS](../../ACTIVE_SESSIONS.md), current default branches and related issues (GitHub; Linear read-only for work before 2026-10-25). Claim nonoverlapping scope. Add a register row if none exists, link legacy evidence, mark design/implementation separately. Write or update the feature spec; log unresolved owner decisions instead of quietly deciding policy.
2. **During work:** update the plan's phase status, contracts and architecture as implementation changes. Draft player and admin instructions alongside commands, menus, permissions, failure messages and setup. Record test limitations truthfully, especially when a plugin cannot compile or live Minecraft is unavailable.
3. **At `status:in-review`:** draft the PR's **Docs impact** list (every guide, spec, register row and site page the change affects and how behaviour changed) and the deploy notes. The smoke-test guide and whatever is needed to run it on dev exist before the developer's test, as now.
4. **Before merge (essential docs, on the feature branches):** correct the docs impact list after the test and fix rounds. Write the **deploy notes**: plugin `config.yml` keys added, renamed or removed and changed defaults (with the YAML to paste; the plugin's `saveDefaultConfig()` never adds new keys to an existing server file, so they are merged by hand on dev and alpha at every deploy), API settings and secrets, migrations, one-time scripts, ports and seed changes. Update the configuration references, the [plugin configuration reference](../admin/plugin-configuration.md) (the key's table and § 2.1) and [production installation](../production-installation.md) when these change. Set the spec/plan status, the smoke-test guide's status and the register's merge column. Then write the changelog entry as a fragment `docs/changelog.d/<issue>-<slug>.md` ([format](../../changelog.d/README.md)), not in [CHANGELOG.md](../../CHANGELOG.md) itself: one sentence a player understands first, then the technical detail, links to the spec, issue and PRs or commits, and an **Admin steps** list. The manager folds the fragments into the changelog at a release. Do not mark a branch-only feature shipped.
5. **At merge** (the merge of the feature branch into `main` once the developer accepted it, [global branch model](../../ai-agents/GLOBAL_AGENT_INSTRUCTIONS.md#branches-releases-and-risk-tiers); for work that finished into `next`, the merge into `next` for the docs sub-issue and session and the promotion of `next` for closing the feature issue): close the feature issue as completed. Put everything on the docs impact list that isn't done yet into one `documentation` sub-issue, `Docs: <feature>`, and start a new session for it right away with the [docs-session prompt](../../ai-agents/docs-session-prompt.md), a short starter for the [`knk-docs-session` skill](../../../.claude/skills/knk-docs-session/SKILL.md) ([global instructions § Shipping a change](../../ai-agents/GLOBAL_AGENT_INSTRUCTIONS.md#shipping-a-change-documentation)).
6. **Docs session (asynchronous, [`knk-docs-session` skill](../../../.claude/skills/knk-docs-session/SKILL.md)):** player, admin and developer guides, architecture, the register's implementation and verification columns, the [guides index](../README.md) row, site or wiki pages and screenshots, written against the merged code and the test results. It amends guide steps that differ from observed behaviour and files issues for gaps it can't close. Under the [global branch model](../../ai-agents/GLOBAL_AGENT_INSTRUCTIONS.md#branches-releases-and-risk-tiers) it branches from knk-workspace `main` (`next` only for work still there), opens its docs PR into that base and merges it itself once its checks pass and its Codex findings are handled (the docs issue counts as `tier:1`, "Branches" rules 3 and 4). Changes to agent workflow files go to `main` by their own PR ("Branches" rule 12).
7. **After live verification and before deploys:** update verification in the register and plan, and use a later changelog entry for actual shipped fixes. Before a deploy to knk-alpha or a tester run, the open player and admin guide items of the features in it are closed, or the developer accepts the gap in the run's preparation plan. Move the session claim straight into the current month's sessions archive file (`docs/reports/sessions-archive/<YYYY-MM>.md`), not to Recently completed. Keep plans' old phase notes as history, but put current status at the top.

## Guide minimums

**Technical/developer:** architecture and component ownership; schema/API/permission contracts; configuration and migration; local/dev setup; test and rollback or recovery path if relevant; source links and limitations. Keep secrets, live hostnames and unverified performance claims out of public docs.

**Player:** who can use the feature, how to reach it, example command/menu path, costs/cooldowns/rewards, what denial/error means, and what other players can see. Use terms from the current UI, not old v1 aliases unless still supported.

**Admin:** prerequisites, permissions, config/form steps, world setup, safe test procedure, effects on existing data and likely failure modes. Point to the player guide instead of duplicating it.

**Changelog:** one entry per coherent shipped capability or correction, dated by merge. Start with one sentence a player understands, then plain behaviour, relevant limitations and **Admin steps** (config keys to merge, migrations, scripts). Keep unreleased design/branch work out of shipped entries. Older merges can be backfilled with evidence and labeled as such; never infer a precise release or live-test date from an old branch name.

## Document headers

Living documents (guides, architecture, specs, plans, the register) start with the title and then one header line:

`**Status:** Current · **Last updated:** YYYY-MM-DD (one-line reason)`

1. The status is one of these five:
   - **Draft:** written but not yet checked against the merged code or a test.
   - **Current:** matches the default branches (or says which branch it describes).
   - **Needs review:** may have drifted from the code; check before relying on it.
   - **Stale:** known to be out of date, kept for reference.
   - **Superseded:** replaced; link the replacement.
2. The header names only the latest change. Older history stays in git, or in a `## Changes` list at the bottom of the
   file, newest first.
3. Fields a document type needs (`**Checked against:**`, `**Applies to:**`, `**Sources:**`, `**Related:**`) go on their
   own lines below the header line.
4. No YAML front matter. Old values map as: `active`, `Active` and "Living document" → Current; `stale` → Stale.
5. Dated reports (`docs/reports/`) and `docs/archive/` keep their headers as written.
6. Don't sweep other files only to fix their header: that collides with parallel sessions. Fix a header when you edit
   the file anyway.

## Addresses and hostnames

knk-workspace is public. Keep LAN and other private addresses, personal domains, tunnel addresses and secrets out of
the docs and out of comments in `scripts/`. Use placeholders: `<nas-ip>` (the NAS), `<pc-ip>` (the developer's PC),
`<console-ip>`, `<playit-ip>`, `<playit-tunnel-host>`, `<personal-domain>`; the real values belong in the developer's
local notes. In a Markdown table or sentence, put a placeholder in backticks, or it renders as an empty HTML tag.
These stay because they are public by decision: the `knightsandkings.net` hostnames (`app.`, `play.`, and `db-dev.`, a
decided name behind Cloudflare Access that isn't set up yet), the project's sending mail address, and the Docker-internal subnets of the alpha stack
(`172.x`, which the compose files in `scripts/` define).

## Consistency checks

- Search the repo for the previous feature or command name before finishing docs; link or correct stale current guides, leaving dated reports and archives intact.
- Validate local relative links and names against files. Review the register's implementation, merge and verification columns against code and documented tests rather than just an issue's closed state.
- If the vision, spec and code disagree, distinguish **intended**, **implemented** and **verified** states; create a follow-up decision or bug issue instead of silently rewriting history.
- Capture safe, shareable feature descriptions and screenshots only after behavior is verified. The register and changelog provide a factual basis for later marketing content, not a promise that every vision item is live.

## Changes

1. 2026-12-07: "at merge" is the merge into `main` again; changelog fragments in `docs/changelog.d/`, PandiO/knk-workspace#1070
1. 2026-11-16: the docs session follows the `knk-docs-session` skill; the docs-session prompt is a starter, PandiO/knk-workspace#425
2. 2026-11-13: § Document headers and § Addresses and hostnames added; header history moved here, PandiO/knk-workspace#305
3. 2026-11-13: docs sessions merge like any session outside a chain; agent workflow files go to `main`
4. 2026-11-13: the phase template archived, pointers to the chain skills and the CI guide, PandiO/knk-workspace#362
5. 2026-11-12: "at merge" under the `next` branch model; docs sessions merge their own docs PR into `next`; finished board rows go to the sessions archive; PandiO/knk-workspace#330
6. 2026-11-10: link to the plugin configuration reference, #295
7. 2026-11-10: essential docs before merge, the rest in a `documentation` follow-up issue and session, PandiO/knk-workspace#292
