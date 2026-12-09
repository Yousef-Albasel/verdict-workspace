# Verdict

Verdict is a workspace for developing ideas with sourced research, a current idea canvas, activities, and notes.

## Run locally

Install Bun and Python, install each app's dependencies, and configure its `.env` from `.env.example`. Keep the backend and agent's `AI_SERVICE_TOKEN` identical. Never commit credentials.

From the workspace in Git Bash:

```bash
./run.sh --check
./run.sh
```

The launcher checks the database, then serves the frontend on `http://127.0.0.1:3000`, backend on `3001`, and agent on `8000`. Ctrl+C stops the processes it starts. SearXNG runs separately through Docker; see `searxng/`.

## Layout

- `Verdict Frontend/verdict-frontend`: Next.js. Routes in `app/`, UI grouped in `features/`, shared components and browser helpers in `components/` and `lib/`.
- `Verdict Backend`: Bun/Express. Application code in `src/`, SQL in `database/` and migration folders, operator commands in `scripts/`, offline checks in `tests/`.
- `Verdict AI`: FastAPI. `src/services/research/` owns research, `workspace/` owns copilot/section analysis, `providers/` owns provider eligibility. Retrieval and model adapters stay in `fetchers/` and `llm/`. Prompts live in `prompts/`.
- `shared/canvas.schema.json`: the canvas contract used by the agent.
- `docs/`: current setup and product notes. `docs/archive/` contains superseded designs.

## Current workspace

Overview contains the current canvas and assumptions. Board manages tasks, investigations and tests. Competition shows source-matched alternatives. Market shows reported figures with their own source excerpts. Build guide compares implementation approaches, papers and practical articles. Evidence is a paginated reading list. Notes supports multiple pages, positioned text and pasted images.

Only an explicit action starts research or generation. Tab changes, activity movement, notes and canvas edits do not queue work. Market and Build guide require their own start action. Copilot answers use saved context; new searches require the per-message search option. Model/search requests can use configured account quota.

Competition also has its own approved research action. It compares sourced offerings, audience, pricing terms and possible differentiation in a paginated table. Expand a row for source passages; Developer mode shows the discovery and rejection funnel. Existing results are retained during refreshes. Start with **Competition → Research competitors** to request the detailed comparison for an idea.

The current idea is edited in place. Branching and idea-version history are not active features. Earlier stored history remains in the database; the cleanup does not delete user data. Concurrency tokens still reject stale writes.

## Provider and evidence behavior

SearXNG has priority for web discovery. Scholarly and firsthand sources supplement it. Provider settings are private and account-scoped; Tavily requires explicit enablement and credit permission. Search and page caches, request deduplication, rate limits and fallbacks remain in place. Provider failures are visible in Developer mode under Settings.

A search result is a lead until readable text is retrieved. Quotes must match the source text; that is not independent fact-checking. Market figures must occur in their cited passage. Implementation plans are suggestions to adapt and validate. Missing evidence stays explicit.

OpenAI is the default model provider. Embedding preparation remains optional: `bun scripts/index-research.ts USER_UUID RUN_UUID --limit=16` previews work; `--write` uses model quota and writes embeddings. Neither startup nor ordinary page navigation indexes sources.

## Checks and operations

- Backend: `bun run typecheck`, `bun test`, `bun run db:check`.
- Frontend: `bun run lint`, `bun run build`.
- Agent: `python -m pytest -q`, `python -m ruff check src`.
- Backend `scripts/check-workspace.ts` and `check-notebook.ts` use the existing local QA account, create disposable projects, and clean them up. They do not call models.
- `bun run migrate` is explicit; startup never changes the schema. Read the SQL before targeting a database.
- `export-research.ts` and agent `scripts/replay_research.py` support local inspection; replay analysis uses model quota. Keep exported source bodies private.

See [workspace behavior](docs/board-workspace.md), [auth setup](docs/auth-setup.md), and [remaining milestones](docs/MILESTONES.md).
