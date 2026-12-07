- **One branch per feature again; `next` retired** ([PandiO/knk-workspace#1070](https://github.com/PandiO/knk-workspace/issues/1070))
  — no game change; developer-facing. Each feature now gets its own `feature/<issue>-<slug>` branch from `main` in
  every repo it touches, with a PR into `main`; the developer tests it on its own and it merges once accepted
  (`tier:1` changes merge as soon as CI is green). The open PRs into `main` are the list of untested work. Sessions
  that overlap stack on each other's branch or, for a chain, share one feature branch named after the parent issue.
  `next` takes no new features: running chains finish into it, the developer promotes it once, then it is deleted.
  Changelog entries become fragments in `docs/changelog.d/`. New `scripts/test-feature.sh` puts every repo on one
  feature branch and warns when the dev database needs a reset. Changed: global agent instructions ("Branches"
  rewritten, D17 in the decision history), the agent workflow design § 2 and § 5, `AGENTS.md`/`CLAUDE.md` in every
  repo, the coordinator, link, manager, digest, design, docs-session and API-endpoint skills, the docs-session prompt,
  the documentation maintenance, CI and agent tooling guides, and the fast-check hook (base `main`, or `next` when
  nearer).
  1. Admin steps (developer, GitHub settings, every component repo and knk-workspace):
     1. Settings → General → "Automatically delete head branches": on.
     2. The `main` ruleset: add "Require branches to be up to date before merging".
     3. After `next` is promoted: remove `next` from the rulesets and delete `next`.
     4. Optional, once: delete the merged `claude/*` branches (about 300; listed in the PR).
