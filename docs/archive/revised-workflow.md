# Verdict: guided research, directions and versions

Status: revised on 2026-10-26. The first analysis runs automatically after research, with persisted stage artifacts and resumable jobs. User reviews are optional inputs to the next proposal. This document records the product contract; live research quality still needs user evaluation.

## Product contract

Verdict helps develop any idea. The primary journey is Intake → Search → Overview → Competition → Market → Risks → Verdict → Refine. Versions and named directions sit around that journey rather than becoming extra mandatory steps. Pitch is available for a current Narrow or Pursue verdict. Verdict labels are categories, not an ordinal score.

Purpose labels: hackathon, startup, side project, curiosity. Migrate existing fun/other values explicitly and preserve old snapshots; do not silently reinterpret a historical purpose. Side project and curiosity omit market sizing by default. Hackathons also omit sizing. Timing means useful enabling changes and constraints, not invented urgency. Startup sizing is optional when adequate evidence exists.

## Stages and user controls

1. **Intake:** restate the rough idea; derive problem, audience, solution, difference, current approaches and constraints. Ask one material fork question, skippable when the distinction is unknown or unnecessary. The user confirms the starting canvas, creating the initial accepted version. Confirmation establishes intent, not factual validation.
2. **Search:** generate assumption-specific and method-independent queries. Evidence extraction and competing-solution discovery can run concurrently over retrieved text. Use bounded provider retries, caching, source exclusions and eligible fallback providers. Stream stages and provisional findings. Preserve the existing read-only activity screen during active research; streaming does not imply instantaneous results. Mark text-match-only findings provisional until relevance checks finish.
3. **Overview:** show up to five substantive findings, contradictions first, with citations and evidence strength. Do not pad to three if fewer usable findings exist. Carry specific early risks forward. Optional agree/disagree reactions and reasons are user judgments, never external evidence.
4. **Competition:** show source-matched products, services, specific methods and workarounds. Include doing nothing as a baseline, explicitly unverified if no evidence describes its consequences. Papers/surveys without a same-task competing method go to background reading. Users can mark direct/indirect, exclude irrelevant entries or add a missing option. Excluding an entry removes it from downstream comparisons but retains its audit record. User-added competitors are unverified until checked. A persistent custom entry is not overwritten by a refresh.
5. **Market:** use reviewed competition plus relevant original evidence to describe demand, switching barriers and timing. Competitor existence, counts, pricing or funding do not prove demand or revenue. Numerical market estimates require sources, dates, geography, assumptions, calculation and uncertainty; label reported measurements separately from derived estimates. Return unknown rather than manufacture a number. For hackathon, side-project and curiosity purposes, keep timing and usefulness without sizing. User insights remain attributed observations.
6. **Risks:** consolidate early flags and research findings into ranked risks. Each risk links to its decisive assumption and relevant evidence, and suggests change / test / accept / drop with a reason. A user can confirm or switch the response. Accepting a risk does not resolve it; drop records a decision to park the direction rather than deleting the idea. Keep IDs stable across stages and versions.
7. **Verdict:** pursue / narrow / pivot / park, confidence and concrete change conditions. Pursue requires direct supporting evidence on the assumption underlying the top risk and consideration of conflicting findings. Evidence that the risk exists is not evidence it has been addressed. Agreement/disagreement with a reason is saved separately from the system judgment; disagreement alone cannot increase confidence.
8. **Refine:** one proposal combines reviewed competition, market, risks, constraints and user input. Show before/after only on changed fields, unchanged intent, tradeoffs and one cheap baseline test tied to the top risk. The test specifies audience or operating conditions, observable outcome, threshold and consequences of failure. Do not always start by building, training or tuning. Accept, modify then accept, branch or reject. Modifying a proposal revalidates its dependencies, locks and evidence links.
9. **New version:** accepting commits an immutable snapshot, its parent, change reason, decision-maker identity, changed fields and the exact stage-artifact references used. The system then invalidates and reruns only affected work. Test results are appended as attributed observations; they reopen linked risks and produce a new proposal without silently changing the accepted canvas.
10. **Pitch:** for a current Narrow or Pursue direction, generate a one-liner, a 60-second pitch and a hackathon variant using audience/tone controls. Keep uncertainty and evidence attribution. Pitch is an artifact tied to a version, not a new idea version. An old pitch remains accessible in history but is labeled out of date when its inputs change.

## Version and direction model

- **Idea:** the user's project, containing one or more directions.
- **Direction:** a named branch with an origin version, current accepted head and its own review draft. Default name: Main. Prefer ordinary language in the UI: “Explore another direction,” “Compare,” “Use changes.”
- **Review draft:** stage outputs, reactions, competitor classifications, risk responses and proposal edits in progress. Autosave these without creating a full accepted idea version on every click. Each decision has an audit event.
- **Version:** an immutable accepted snapshot. Store parent version, direction, actor, reason, changed fields and immutable artifact references. Restore creates a new version; it never overwrites history.
- **Stage artifact:** an immutable result with stage name, base version, dependency fingerprint, source references, model/prompt revision and status. Preserve old artifacts for reference. Newer work changes which artifact a draft points to, not the original output.
- **Decision event:** agree/disagree, include/exclude, risk response, accept/reject, branch or test result, with actor/time/reason and target IDs. User-facing history is a concise summary of these events.

Accept advances only the current direction. Branch creates a new named direction from a selected accepted version or a reviewed proposal; inherited references remain traceable to that point. It does not copy subsequent parent edits or decisions. Source documents can be reused, but applicability to the new audience/method must be reassessed.

Directions appear beneath one idea in the dashboard, with a direction picker near the idea title. Do not clutter the dashboard with one unrelated project card per fork. Existing separate-project forks can retain their IDs while a lineage grouping layer brings them under the original idea. Never migrate by deleting or rewriting old versions.

Compare directions side by side: audience, approach, differentiator, top risk, verdict and next test. Bringing changes back creates a proposal against the destination head. The user chooses fields and accepts explicitly. Evidence never transfers as direct support merely because its source document is shared. No automatic merge is required for the first implementation.

The model sees the active direction's current accepted canvas, current review decisions, relevant evidence, unresolved risks and concise applicable rejection reasons. It does not receive the full version graph, old chats or another direction's ongoing work. An explicit historical comparison may load the selected snapshots for that operation only.

## Selective reruns

Use explicit dependency fingerprints, not an LLM deciding what to rerun. Each job records its direction, base version and expected inputs. Persist late results for their original revision, but never replace current artifacts when the head/input fingerprint has changed. Do not hold database locks while calling models or providers.

| Change | First affected work | Downstream work |
| --- | --- | --- |
| Title or cover only | Presentation | Pitch if its text uses the title; no research |
| Audience or problem | Relevant evidence queries/relevance review, competition | Market, risks, verdict, refine, pitch |
| Proposed method/solution | Technical evidence and method alternatives | Affected competition/market claims, risks, verdict, refine, pitch |
| Competitor inclusion/classification | Competition draft | Market, risks, verdict, refine, pitch |
| Purpose, budget or timeline | Research priorities and affected feasibility | Applicable market section, risks, verdict, refine, pitch |
| User insight or test result | Linked evidence/assumption and risk | Affected market/competition claims, verdict and proposal |
| Risk response or verdict disagreement | Decision record | Proposal and pitch; recompute verdict only if underlying evidence/assumptions changed |
| Pitch audience/tone | Pitch | Nothing else |

Intake is not rerun after a confirmed idea changes. The accepted patch updates the canvas directly. Unaffected source documents and artifacts are reused. A changed audience can reuse a technical paper while losing the claim that a review validates the new audience's adoption. Mark stale derived conclusions visibly while refreshing, and never display a stale Pursue as current.

## Navigation and responsiveness

One stage navigation: Overview, Competition, Market, Risks, Verdict, Refine, Pitch. Generate the first analysis without requiring user review between stages. Persist and reuse completed outputs; browsing tabs and reloading must not trigger model calls. Each tab shows its own running, queued, ready, stale or failed state. Pitch requires a current Narrow or Pursue verdict.

Research work streams during Search. Reviews update the saved draft, and Update analysis recomputes affected outputs into a proposal. Agreement and disagreement select immediately with Saving/Saved feedback and rollback on failure. They do not change evidence strength or the accepted canvas; accepting a proposal creates a version. Technical failures remain in Developer mode; ordinary users see material limitations, missing evidence and recovery actions.

SearXNG receives the first search wave across scholarly discovery, people's experiences, competitors and practical evidence when enabled. Specialist providers still supply abstracts and original accounts. Other eligible web engines recover failed or empty searches. Provider limits, opt-in for paid credits, source filtering and quotation verification still apply. A failed local engine enters cooldown instead of repeating its timeout for every query.

The planning call first proposes up to four unverified competitor/market hypotheses. Their verification queries receive reserved slots within the existing search budget. The source extraction and final synthesis can reject or revise those suggestions. Hypotheses are retained in the research plan for inspection, never inserted into evidence or accepted competitors by themselves. Final market synthesis uses retrieved evidence; missing verification remains an explicit gap.

History and directions are secondary drawers, loaded on demand. Fetch the visible stage and compact current summary first. Avoid full version/report payloads and write locks on ordinary reads. Poll only while work is active and prevent overlapping polls.

## Implementation milestones

1. **Contracts and lineage:** risk/assumption links, stage artifacts, review decisions, direction grouping and dependency fingerprints. Preserve existing reports and versions. Essential checks: ownership, stale writes and branch isolation.
2. **Guided journey:** intake fork question and purpose mapping; streamed dual research tracks; Overview and editable Competition; real Market/Timing output with source/estimate constraints. No fabricated fillers.
3. **Decisions and refinement:** risk responses, guarded verdict, consolidated proposal, top-risk test and explicit accept/modify/branch/reject. Correct legacy evidence on display without overwriting archived records.
4. **Selective reruns and history:** dependency invalidation, late-job protection, named directions, compare, restore and reviewed transfer of changes. Test results reopen affected work.
5. **Pitch and usability:** three pitch formats, stage-aware loading, compact dashboard and developer diagnostics. Essential compile/security/data-integrity checks only; broader research-quality review remains with the user unless requested.

Previous in-progress quality/performance fixes are retained as foundations, but a full guided workflow is not yet implemented or verified. Do not report these milestones as complete based on the earlier six-milestone plan.
# Superseded by the research board

The current product direction is documented in [board-workspace.md](board-workspace.md). The linear workflow below is retained as historical implementation context; Refine, Verdict and Pitch are no longer default workspace tabs or automatic follow-on jobs.

