# Current workspace

Overview shows one current idea canvas, working assumptions and research state. Users can edit fields directly. Model suggestions show proposed changes and only affect the canvas when accepted; protected fields cannot be changed by a model suggestion.

Board contains activities with To do, In progress and Done states. Tasks, investigation questions and tests support notes, due dates, movement and deletion. Activity writes do not call models or change the idea canvas.

Competition lists only source-matched products, services or methods. Retrieval dates and stale-data notices distinguish recently retrieved material from findings that need a fresh check. This does not guarantee a product is still available.

Detailed Competition research is a separate approved job. It discovers candidates around the audience/problem, searches candidate product and pricing pages, and compares up to six supported alternatives. Two model stages handle discovery and comparison; provider retries may still occur within their configured limits. Search/page caches are reused, retrieval has time/page limits, and readable passages are selected throughout each page. Candidate mentions alone are not treated as verified offerings.

The comparison table shows audience, offering, original pricing terms when available, fit and proposed differentiation. Fit, reasons to choose, switching barriers and differences are interpretations; missing data is not a competitor weakness. Expand a row to inspect its source passages. Four alternatives per page and relationship/search filters keep the view manageable. Competition excerpts also appear in Evidence, and the copilot receives the active comparison context. Refresh failures retain saved comparisons. Developer mode exposes candidate rejection and provider-query diagnostics; ordinary views show coverage and missing information.

Market displays numbers reported in the cited passage, with scope and dates. A price is not demand; an adjacent industry statistic is not automatically the idea's addressable market. Missing figures are left missing. Build guide compares implementation methods and provides sources plus proposed practical steps. Papers may be abstracts rather than reviewed full texts.

Evidence presents relevant checked excerpts as a vertical reading list with search, stance filtering and eight entries per page. Supplementary Market, Build guide and copilot excerpts also appear there. Notes supports multiple pages, text/image positioning, clipboard image uploads, local recovery, undo/redo and revision-safe saves.

## Explicit research approval

Initial research starts from confirmed intake. A Market or Build guide job requires its own explicit start action; finishing research does not automatically queue other sections. Approval is recorded with user, section, current-state token and timestamp. Request IDs prevent duplicate submissions. Stale interrupted section jobs fail instead of re-running themselves.

Opening tabs, moving tasks, saving notes and editing the canvas only read or save data. Canvas changes can mark saved findings stale; the user decides whether to research again. Copilot Send approves an answer from saved context. The separate per-message search checkbox approves fresh source discovery, and resets after sending.

Build guide uses bounded web and scholarly discovery, validates source quotations, and labels uncited steps as proposed. No fresh research or paid model calls are needed to view saved results.

## Storage and diagnostics

The active idea is stored once in `verdict_private.idea_state`. A changing UUID is an optimistic concurrency token, not archived history. Version and branch endpoints and application modules are removed. Historical database tables remain intact but inactive.

Activities, notebooks, chat and current canvas have independent write paths. Note images and provider tokens remain private. Developer mode reveals diagnostic details; ordinary views show only actionable coverage/status messages.

Fetch caches, account-scoped provider controls, source URL validation, exact quotation checks, tracing and bounded model context remain part of the implementation. Runtime latency still depends on the database and source/model providers. Current verification does not certify live research quality across every idea category.
