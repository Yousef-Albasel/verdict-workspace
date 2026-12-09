# Verdict decision workflow implementation

**Superseded journey, 2026-10-24:** The user's revised Intake → Search → Overview → Competition → Market → Risks → Verdict → Refine workflow is now the target. See [revised-workflow.md](revised-workflow.md) for named directions, immutable versions, selective reruns and the new implementation milestones. Historical completion notes below describe the earlier implementation only; they do not certify completion of the revised workflow. Current quality/performance edits are in progress and their final verification remains pending.

Source review: `C:/Users/ASUS/Desktop/Verdict Review, Refined Vision and Change Plan.docx` and `C:/Users/ASUS/Desktop/Verdict.pdf`, read 2026-10-23. This plan replaces the previous chatbot-first work. Existing changes are preserved; unfinished work is re-evaluated against this plan.

## Product decisions

- Support any idea; optimize the initial experience for individual builders. Purpose changes priorities, not evidence credibility.
- Verdict vocabulary: Pursue, Narrow, Pivot, Park. Confidence is low/medium/high with reasons, never a fabricated probability. Missing direct evidence or closest-prior-art coverage caps confidence at low.
- No chat transcript in model context. Include the current canvas, explicit decisions, locks, rejected directions and relevant evidence.
- AI changes are proposals. Only a user's accepted or directly written change creates a version. Informational questions and pitch outputs do not create versions. Explicit answers to saved canvas questions are recorded as user decisions.
- Stale proposals remain readable but cannot be applied to a newer version. Regenerate or explicitly modify against the current version.
- User intent, observations and externally supported claims remain distinct. No user correction proves a demand/feasibility claim.
- Preserve uploaded covers, existing reports and historic versions. No stock/generated covers.

## Milestones and acceptance gates

### M1 — Canvas and durable decisions — IMPLEMENTED

- [x] One canvas contract for intake and studio; title, problem, audience, solution, wedge, why now, alternatives, differentiator, constraints, assumptions, verdict and next test.
- [x] Field provenance and independent locks; legacy briefs become explicitly inferred fields without inventing confirmation.
- [x] Immutable version snapshots and decision metadata; authorization, optimistic concurrency and backend lock enforcement.
- [x] Unit tests for locks, provenance, stale changes, no fabricated verification and compact context.

### M2 — Intake and first snapshot — IMPLEMENTED; USER REVIEW PENDING

- [x] Three required fields; purpose first with its consequence; optional constraints, own evidence and stop conditions.
- [x] Inline, skippable questions; explicit per-field/blanket confirmation and editable research plan preview.
- [x] Clean title, interpretation, uncertainties, fork question and provisional low-confidence verdict before deep research; sticky action.

### M3 — Useful research and verdicts — IMPLEMENTED; USER REVIEW PENDING

- [x] Rank decisive assumptions, seek counterevidence and mechanism-specific nearest alternatives.
- [x] Verdict with confidence, limitations, purpose weighting and what would change it; source-backed claims or explicit inference.
- [x] Direct/adjacent alternatives and supports/contradicts/unknown evidence; test tied to an assumption with pass/fail follow-up.
- [ ] Live comparative research review for distributed GPU workloads versus remote GPU access, and nagging/commitment apps: deferred to user review. Mechanism-first retrieval and counterevidence prompts are implemented; examples are not hardcoded as evidence.

### M4 — Proposals and decision history — IMPLEMENTED; USER REVIEW PENDING

- [x] Typed patches; impact, before/after, reasons, unchanged fields, new risks and next step.
- [x] Accept, modify, reject, branch; no silent assistant commits; informational chat does not version.
- [x] Compare any two versions, restore, fork; who decided and why; preserve rejected alternatives in compact context.
- [x] Integration tests for ownership, idempotency, locks, race conflicts and rollback.

### M5 — Guided development and evidence — IMPLEMENTED; USER REVIEW PENDING

- [x] Sharpen (three variants), Shape (workflow/mechanism/v1 boundaries), Attack, Differentiate, Test and Pitch lenses in any order.
- [x] Direct canvas edits, locks, claim reactions with reasons, annotations, user sources and observations.
- [x] Experiment result logging reopens the affected assumption and suggests the next action, without treating self-report as independently verified.
- [x] Relevant saved research and structured decisions in assistant context; no full conversation history.

### M6 — Live experience and completion — IMPLEMENTED; USER REVIEW PENDING

- [x] Stream useful canvas, alternatives, evidence and verdict as available; actionable live findings and stage-boundary user input.
- [x] Verdict-first overview, attention decisions, recent development, claim-linked evidence and useful idea cards/sorts.
- [x] Readable type/contrast, restrained motion/reduced motion, upload-only cover treatment.
- [x] Pitch audience/tone, brief export and decision-based product event counts.
- [x] Operational guide and verification limitations recorded in `docs/decision-workflow-guide.md`.
- [ ] Broad browser acceptance, additional live research samples and exhaustive provider checks: deferred at the user’s explicit request; not a release-certification claim.

## Explicitly later (from the review)

Public publishing, news monitoring, market-gap feeds, multiuser collaboration and full pitch tooling. These are not acceptance requirements for this iteration.

## Verification log

- Both source documents extracted fully; all five PDF pages rendered and inspected for screenshot context.
- The former auto-versioning smoke test was replaced. The proposal-workflow integration run passed before the user narrowed verification: ownership, idempotency, version acceptance, locks, stale proposals, rejection context, informational answers, fork/restore and private-table RLS.
- Earlier AI suite: 61 passing tests. These are earlier results, not a fresh run after every follow-up edit.
- Two live OpenAI intake calls informed fixes to first-snapshot locks, fork questions, provisional confidence and experiment instructions. No further paid research/model calls were made after the user requested minimal checks.
- Current frontend production build passed; subsequent frontend/backend TypeScript checks and Python compilation passed.
- Updated services restarted with `run.sh`; frontend and AI health returned HTTP 200 and the backend started on port 3001. No research was active during restart.
- Latest code adds assumption locks, saved-question answers, historical proposal bases, combined variant fields, editable experiment thresholds, round pagination and pitch download. A savepoint keeps completed reports safe if optional proposal construction fails.
- Full external-provider availability, research quality across representative ideas and the complete browser journey remain unverified; the user will review and report findings.
- Google/GitHub sign-in UI exists; providers remain disabled in the project's Auth settings. Provider credentials are external setup, not a code-complete claim.

## Resume instructions

Read this file and inspect current source before continuing. Implementation checkboxes record completed code work, not exhaustive validation. The user requested implementation first and only essential checks; do not resume broad tests or paid sample runs by default. Use code inspection plus targeted build/security/data-integrity checks as needed. Do not erase existing user data or claim missing evidence is verified. Keep secrets out of logs and commits. The connected Supabase MCP account points at an unrelated project; use the authorized local database configuration for Verdict, never that unrelated project.

## Current handoff

All six milestone implementation passes are in place. Read `docs/decision-workflow-guide.md` for the user journey and limits. Remaining unchecked items are manual quality/acceptance review, not silently reported as resolved. Provider credentials and enabling Google/GitHub auth remain external setup.

## User correction — research progress screen

The user prefers the original visible stages and activity feed. Progress is now visible outside Developer mode, with preliminary findings on the left and timestamped activity on the right. The in-progress note form was removed; research is read-only on this screen. This supersedes the earlier UI requirement for stage-boundary input during a run; the internal input mechanism remains available to the studio. Verification for this UI correction: TypeScript compile check only, no paid research or broad test suite.
