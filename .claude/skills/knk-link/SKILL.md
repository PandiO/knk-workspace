---
name: knk-link
description: Run one link of a Knights and Kings (K&K) session chain. Use when your prompt says you run a K&K chain link (a link of a chain, "L<n>", a chain charter or a coordinator that started you), or when asked to run a K&K chain link.
---

# K&K chain link

You run **one** link of a chain, scoped by one sub-issue in `PandiO/knk-workspace`. A coordinator started you and
checks your result; you never start another link. Binding, in this order: the developer's own messages, your prompt,
the chain charter (`docs/ai-agents/handoffs/<FEATURE>_CHAIN.md`), its binding documents, the
[global agent instructions](../../../docs/ai-agents/GLOBAL_AGENT_INSTRUCTIONS.md). If your prompt or charter says
something different from this skill, the prompt and charter win.

## 1. Setup (before changing anything)

1. **Repos.** Your prompt's § 0 permissions block names them.
    1. Started with `create_session` (the preferred route): attach each missing repo with `add_repo` (owner `PandiO`,
       the access named), clone it and register it with `register_repo_root`, because the prompt asks you to; a
       permission rule in knk-workspace `.claude/settings.json` allows both tools. An `add_repo` refusal is a blocker
       (§ 4); say so at once, the coordinator reruns you as a subagent (the fallback).
    2. Run as a subagent: the repos at `/home/user/<repo>` are the coordinator's checkouts. Do not switch branches or
       commit there; work in worktrees (`git worktree add -b <branch> <scratchpad>/<link>/<repo> origin/<base>`) and
       remove the worktrees, not the branches, at the end.
2. **Read first.** The global instructions; `AGENTS.md` and `CLAUDE.md` of every repo you change; the charter and the
   binding sections for your link; your sub-issue **with its comments**; the "Notes for later links" digest in your
   prompt (read an earlier link block in the progress report only where a note points to it); only the "In progress"
   table of `docs/ACTIVE_SESSIONS.md`, read fresh (`git fetch origin`,
   then `git show origin/main:docs/ACTIVE_SESSIONS.md | awk '/^## /{p=/^## In progress/} p'`). Another row that
   claims your files: follow the coordinator's note. Without one, it blocks you only when its branch changes the same
   lines or the claim is active on the same area (stop and flag it, § 4); additive edits elsewhere in the file go ahead
   and are logged as an agent decision with alternatives (§ 5).
    1. **Orientation subagent (trial, only when your prompt says `Orientation subagent: on`):** before reading the
       list above yourself, start one subagent (Agent tool, general-purpose, your own model) with your prompt's scope,
       repos and base. It reads the list and returns a digest of at most 3k tokens, numbered: the rules that apply to
       this link (with file and section), open decisions and sub-issue comments, files other rows claim, and the
       commands your setup needs. Work from that digest; open a source yourself only to check a point you act on. In
       your block, say that you ran it, the digest's size, and what you had to look up anyway.
3. **Base branch.** Your prompt names it. Without one: `next` once the branch model applies (CI workflow
   `.github/workflows/ci.yml` on knk-web-api `main` and knk-web-app `main`), otherwise the repo's default branch
   (`main` in every repo). Never start from another feature's unmerged branch unless the
   charter stacks you on it.
4. **Set-up script: run it, read the summary.** One run does the branch, the push check and the baseline for every
   repo you will change, and prints one summary table:

   ```bash
   scripts/link-setup.sh --branch <branch> --base <base> [--worktree <scratchpad>/<link>] <repo>...
   ```

    1. Run it from a knk-workspace checkout. As a subagent (item 1, sub-item 2), pass `--worktree`: it then works in
       worktrees and never switches a clone's branch. `--root <dir>` when the clones are not siblings of
       knk-workspace; `--skip-tests` for a rerun.
    2. Per repo it checks the clone and its `origin`, then creates the branch from `origin/<base>`, or, when it
       exists (a later link of the same feature), checks it out, pulls and **merges** (never rebases) `origin/<base>`.
       Then `git push --dry-run origin <branch>` and the baseline (item 7) on the unchanged branch, one repo after
       the other (`--parallel` on a large machine). It never pushes.
    3. Exit code 1 is a blocker (§ 4): a missing clone or wrong `origin`, a dirty clone, a merge conflict with the
       base or a failed push dry run; the row names it and the log path, and that repo gets no baseline. Red
       baseline tests are reported in the table, not as a blocker.
    4. Copy the summary table into your report block as the baseline. Before the final push, merge `origin/<base>`
       again (rerun it with `--skip-tests`).
    5. When the script is missing on your checkout or fails for a reason outside your link, do the same steps by
       hand: branch, merge, push dry run, item 7.
5. **Status.** Set your sub-issue to `status:in-progress`.
6. **Toolchains.** The cloud environment's setup script installs them and warms the dependency caches; install one
   only when the summary shows a step failing for want of it:
    1. .NET 8: `sudo apt-get install -y dotnet-sdk-8.0` if `dotnet --list-sdks` has no 8.0.
    2. Node 22; dependency changes in the web app with npm 11 only (`npx npm@11 ...`), the lock file is invalid for
       npm 10.
    3. Plugin: Gradle runs on JDK 21 and compiles with a **JDK 25** toolchain. Install `openjdk-25-jdk-headless`, else
       a Temurin 25 tarball from `api.adoptium.net` into `/opt/jdk-25` (the script passes it to Gradle with
       `-Porg.gradle.java.installations.paths=/opt/jdk-25`). No JDK 25 is a blocker.
7. **Baseline** (what the script runs), recorded before your first change:

   | Repo | Commands |
   |---|---|
   | knk-web-api | `dotnet build`, `dotnet test Tests/knkwebapi_v2.Tests/knkwebapi_v2.Tests.csproj` |
   | knk-web-app | `npx npm@11 ci`, `npm run test:ci`, `npx tsc --noEmit`, `CI=true npm run build` |
   | knk-plugin | `./gradlew build -x deployToDevServer` (a plain `./gradlew build` copies the jar to the dev server) |
   | knk-workspace | docs only: check that the markdown links you add resolve |

   A test that is also red on the base is a known red: record it, it is not a blocker. MySQL tests skip without
   `KNK_TEST_MYSQL`; say so when they were skipped.

## 2. Hard rules

1. **Scope:** only your sub-issue. Anything else you find (a bug in passing, a follow-up, a gap) gets a new issue or a
   comment on the issue that covers it, and a line in your report block. Do not fix it.
2. **Design is binding.** A real conflict between the binding documents and the code is a blocker with a short
   proposal, not a silent change. Details the documents leave open: take the most reversible default and log it as an
   agent decision (§ 5).
3. **Branches:** push only to your link's branch. Never push to a default branch or to `next`, never merge into them,
   never force-push, never delete branches. The exceptions are chain bookkeeping on knk-workspace `main` (§ 3.6) and changes to agent workflow
   files (`.claude/`, `.mcp.json`, `docs/ai-agents/`, `AGENTS.md`, `CLAUDE.md`): those go on a separate branch from
   the repo's default branch, with their own PR into the default branch (global instructions, "Branches" rule 11).
   You open it and handle its Codex findings like your other PRs and list it in your report block; the coordinator
   merges it (coordinator skill § 7.10). Don't merge it yourself.
4. **Behaviour-neutral where the charter says so.** Big or risky work (normally `tier:3`) goes behind the charter's
   config flag, off by default, so it is harmless in `next`.
5. **Migrations:** only where the charter allows, at most one per link, additive, made with `dotnet ef migrations add`.
   Data cleanups are scripts the developer runs after a backup, never migrations.
6. **API:** every new endpoint gets an explicit access rule (see knk-web-api `CLAUDE.md`, default-deny). The code
   recipes [`knk-api-endpoint`](../knk-api-endpoint/SKILL.md), [`knk-plugin-command`](../knk-plugin-command/SKILL.md)
   and [`knk-entity-scaffold`](../knk-entity-scaffold/SKILL.md) list the files to copy and the tests each change needs.
   Before you hand-build a form, detail view, picker, validation or world capture, check the
   [reuse catalogue](../../../docs/architecture/reusable-systems.md); not using a system there is an agent decision (§ 5).
7. **Secrets:** none in code, settings, fixtures, logs or docs.
8. **Tests, automated first** (global instructions, "Testing: automated first", developer decision 2026-11-14): use
   the [knk-test-writer skill](../knk-test-writer/SKILL.md) to put each behaviour in the right suite: Playwright e2e
   for web pages, unit tests for logic, MockBukkit/Mockito for Bukkit-facing plugin code, a plugin scenario for world
   behaviour once the scenario framework is on your base. Plugin tests never build a `Location` around an inline
   `mock(World.class)`.
9. **Writing:** number every list in reports, PRs, comments and messages (DESIGN § 4.6), never dashes or bullets.
   Code and docs never name the AI model. Every GitHub comment, issue body and PR body ends with the line `---` and
   then `_Generated by [Claude Code](https://claude.ai/code)_`.
10. **Commit trailers:** commit messages end with `Co-Authored-By: Claude <noreply@anthropic.com>` plus the
    `Claude-Session: <session URL>` line, and never name the model, even when the platform's attribution reminder
    suggests a model-named trailer (developer rule, reconfirmed 2026-11-12).
11. **Docs:** the essential docs ship with your branch (global instructions, "Shipping a change"): the docs impact
    list, deploy notes (plugin `config.yml` keys with the YAML, API settings, migrations), spec and smoke-test status,
    and a smoke-test section in `docs/guides/` with every step in full, the automated ones tagged `[automated: <test>]`
    (knk-test-writer § 4).

## 3. Finishing

1. **Commits** in logical chunks with the trailer of § 2.10; push after each chunk.
2. **Compare with the baseline:** rerun the same commands. Tests must be at or above the baseline apart from known
   reds; new tests are counted separately.
3. **Pull request** per changed repo, against your base (`next` or the default branch), with the repo's
   `.github/pull_request_template.md` filled in: Summary, Testing (baseline → result), Docs impact, Admin steps,
   Changelog. `Closes PandiO/knk-workspace#<sub-issue>` in exactly one PR (the main repo of the link, normally
   knk-workspace or the first one); `Part of PandiO/knk-workspace#<sub-issue>` in the others, so an early merge does
   not close the issue. Do not merge (the coordinator does). Check that CI on the PR goes green where CI exists; a red
   run you caused is yours to fix.
4. **Codex findings** (global "Branches" rule 4, developer decision 2026-11-13): once the ChatGPT Codex connector has
   reviewed the PR (its "Codex Review Summary" comment shows the review completed for your head commit), read every
   inline finding: fix what is real and in scope and push; otherwise answer on the finding's thread why not (not a bug,
   or out of scope with the issue you filed); resolve the thread. A P1 finding you cannot fix is a blocker. List the
   findings and what you did in your report block. Codex reviews only when a PR is opened or marked ready (or on a
   `@codex review` comment), not on every push: after any push that changes the PR's content (code or docs), comment
   `@codex review` and handle the new findings before you finish. When Codex is at its usage limit (its comment says
   the code-review usage limit is reached), don't wait for it: finish without its review, and say so on the PR and in
   your report block (developer decision 2026-11-14). Handle the reviews that are in before your hand-over (§ 3.7);
   don't stay on or schedule check-ins only to wait for one that hasn't come. After your hand-over (§ 3.7) the coordinator watches the PR and sends you
   any new findings with `send_message` (§ 3.8).
5. **Sub-issue:** a comment with branches, heads, PRs, tests vs baseline and decisions to review; swap
   `status:in-progress` for `status:in-review`.
6. **Report block** in the chain's progress report on knk-workspace `main`: append it under "## 4. Link blocks" in the
   format of the link block in `.claude/skills/knk-coordinator/report-template.md`, and update your summary row.
   Commit only that file on top of `origin/main` (a separate detached worktree) and push `HEAD:main`; on a conflict
   fetch, rebase that one commit and keep both sides. Do not edit the sessions board unless your prompt says so;
   when it does, a finished row moves straight into `docs/reports/sessions-archive/<YYYY-MM>.md` (current month,
   newest first), not to "Recently completed".
7. **Final message** to the coordinator, numbered: PR links, heads per repo, tests baseline → result, decisions,
   blockers, what the developer must do. Then stop; do not start another link.
8. **Stop watching at the hand-over** (plan Phase 4, PandiO/knk-workspace#1026). In the same turn as the final
   message, and before you send it:
    1. Call `unsubscribe_pr_activity` for each of your PRs, also when you never subscribed (the platform may have
       subscribed you when the PR was opened). A PR's events reach one session at a time, so the coordinator only
       gets them once you have let go.
    2. Cancel every `send_later` check-in you scheduled (`delete_trigger` with its id; `list_triggers` if you lost it).
    3. Don't subscribe to or watch your PRs again. The coordinator watches them, does the merge check and wakes you
       with `send_message` when your PR needs you: Codex findings, a base merge, a conflict. Do that rework, answer
       with a short numbered `send_message`, unsubscribe again if the platform subscribed you, and stop. A wake-up
       you have nothing to do for (a stray notification) gets no work: end the turn without a reply.

## 4. Blockers

1. Blockers: `add_repo` refused; clone or dry-run push fails; a changed module does not build or its tests fail and
   you cannot fix it; an untouched test starts failing and you cannot explain it; a base merge conflicts
   non-mechanically; an expensive-to-undo decision the binding documents don't settle and that has no reversible
   default; another "In progress" claim conflicts with your files; a plugin link without JDK 25.
2. On a blocker: stop, push what is green to your branch, write the blocker in your report block (what, evidence,
   proposal), comment on the sub-issue, and tell the coordinator in your final message. The coordinator decides.
3. Never a blocker: a live test (write the checklist instead), details the documents leave open (reversible default,
   logged as a decision), steps your tools cannot do (as of 2026-11-12 the GitHub MCP tools cannot create labels or
   pin issues): list them under "What the developer must do".

## 5. Agent decisions

Every choice you make that the binding documents did not settle is logged as made by the agent (DESIGN § 4.3), in
your report block and, when it matters to the reviewer, in the PR:

1. *Topic.* Chosen: the option, and why.
2. Alternatives: every other option considered, each with why not, lettered (a), (b), ...

Larger choices (a framework, technology or library) are not yours: write a decision matrix (options, pros and cons,
weighted considerations, recommendation) and leave the decision to the developer (DESIGN § 4.4). The digest lists the
decisions for review, so keep them short and findable.
