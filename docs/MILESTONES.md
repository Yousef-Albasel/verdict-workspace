# Verdict milestones

This is the current roadmap. Earlier plan documents are historical references;
the active product is a current idea canvas, activity board, sourced research and
contextual copilot. Research starts only from an explicit user action.

Commits created on 2026-10-28 organize existing work by implementation milestone.
They do not recreate historical dates. Component commits are grouped by theme;
the pinned workspace snapshot is the integration point to run the full product.

| Milestone | Implementation | Acceptance / remaining work |
| --- | --- | --- |
| M1 — Secure foundations | Account settings, authentication, private provider credentials, contracts and persistent research jobs | Verify Google/GitHub sign-in against the intended deployed callback URLs |
| M2 — Research and source reliability | SearXNG-first web discovery, scholarly sources, competition discovery, source excerpts, diagnostics and provider controls | Review research quality across several unrelated idea categories and live provider failure cases |
| M3 — Current idea workspace | Editable canvas, activities, notebooks, paginated evidence, competition, market and Build guide; inactive version/branch routes removed | Review live research quality and implementation-guide usefulness across unrelated domains |
| M4 — Performance and local operations | Atomic note writes, request deduplication, bounded model context, connection reuse, concurrent page reads, timing logs, runner and workspace setup | Measure cold/warm latency across a representative set of questions and research requests |
| M5 — Launch readiness | Planned | Deployment supervision, distributed quotas, cancellation, retention/deletion policy and production access review |

Implementation checkpoints are closed only for their stated scope. Verification
and launch work remain open issues; a closed implementation milestone is not a
claim that every provider or user journey has passed acceptance.

## Repository roles

- [AI agent](https://github.com/Yousef-Albasel/Verdict): Python service, prompts, fetchers and evidence synthesis. Existing history is retained.
- [Backend](https://github.com/Yousef-Albasel/verdict-backend): Bun/Express API, ownership, persistence, jobs and migrations.
- [Frontend](https://github.com/Yousef-Albasel/verdict-frontend): Next.js workspace. Existing initial commit is retained.
- [Workspace](https://github.com/Yousef-Albasel/verdict-workspace): exact component revisions, shared JSON contracts, local runner, setup and roadmap.

## Commit conventions

Use `feat(mN)`, `fix(mN)`, `perf(mN)` or `chore(mN)` for milestone changes. Use
`codex/<topic>` for new work branches, and reference the relevant GitHub issue in
the commit or pull request. Save and push component changes first, then commit
their updated submodule revisions in the workspace repository.

Local environment files, credentials, QA accounts, downloaded source bodies,
diagnostics, generated output and private planning assets are excluded from Git.
