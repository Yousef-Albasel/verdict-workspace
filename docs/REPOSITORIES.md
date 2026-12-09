# Clone and work with Verdict

All four repositories are private. Authenticate Git with a GitHub account that
has access before cloning.

```bash
git clone --recurse-submodules https://github.com/Yousef-Albasel/verdict-workspace.git Verdict
cd Verdict
```

The workspace preserves the folder layout required by shared schemas:

```text
Verdict/
  Verdict AI/                         # Python service, existing Verdict repo
  Verdict Backend/                    # Bun API
  Verdict Frontend/verdict-frontend/   # Next.js app
  shared/                             # JSON contracts used by the services
  docs/
  searxng/
  run.sh
```

## First setup

Create a Python environment at `Verdict AI/.venv-win` on Windows or `.venv` on
Linux/macOS. Install the AI `requirements.txt` and `pytest`; run `bun install`
inside the backend and frontend. Copy each service's `.env.example` to `.env`
and configure your own credentials. Never commit the resulting `.env` files.
The shared `AI_SERVICE_TOKEN` must match in backend and AI configuration.

For local SearXNG, copy `searxng/searxng/settings.yml.example` to `settings.yml`,
replace the placeholder secret with a random secret, then run `docker compose
up -d` in `searxng`. Local settings are ignored by Git.

Read the backend migration instructions before initializing a new database.
`./run.sh --check` checks local prerequisites; `./run.sh` starts the three services.

## Updating an existing clone

Save or commit local changes first, then:

```bash
git pull --ff-only
git submodule update --init --recursive
```

Submodules intentionally pin exact commits. To change a component, enter its
folder, create a work branch, commit and push there. Open a pull request in that
repository. After the change is ready, update the workspace's submodule pointer
and commit it here. Do not run a force reset or force push to synchronize them.

## Validation

Frontend and backend: TypeScript checks. AI: focused offline tests. Database and
live model checks require local credentials and explicit test data; they are not
run automatically during checkout or startup. See `board-workspace.md` for the
latest timing observations and verification limitations.
