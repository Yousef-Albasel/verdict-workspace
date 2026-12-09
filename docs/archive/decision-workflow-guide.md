# Using Verdict's decision workflow

Start from Git Bash with `bash /f/Verdict/run.sh`, then open http://127.0.0.1:3000. Keep the terminal open; Ctrl+C stops the three services. Existing `.env` configuration remains in use. Do not put API keys into an idea or prompt.

## Start an idea

Enter the idea and review the first canvas. Choose your purpose, correct the problem, audience and proposed difference, and answer or skip the fork question. Optional context includes the mechanism, constraints, stop conditions and your observations. Edit the research topics before choosing **Save canvas & research**.

The first verdict is provisional and low confidence. Confirming a field means “this describes my intent,” not “this claim is proven.”

## Develop it

Open an idea from the sidebar or dashboard and choose **Open canvas & decisions**. The accepted canvas stays visible beside development rounds:

- **Sharpen:** three narrower directions. Select one, or choose **Modify first** to combine fields from other directions.
- **Shape:** mechanism, workflow and the boundaries of a first version.
- **Attack:** decisive risks and counterevidence.
- **Differentiate:** a specific gap against the closest known approaches.
- **Test:** a cheap experiment or interpretation of logged results. Modify its steps and threshold before accepting if needed.
- **Pitch:** audience/tone controls and a downloadable Markdown pitch.
- **Ask a question:** an informational answer without creating an idea version.

An AI round does not silently rewrite your idea. Review and accept, modify, reject with a reason, or save a separate direction. Accepted changes and direct edits create versions. Answering a saved canvas question also records a version of your intent. Asking an informational question or generating a pitch does not. This supersedes the old automatic-chat-version behavior.

Locks protect field values and assumptions. Unlock separately before changing a protected value. A proposal for an older version stays readable but must be regenerated before it can be applied to a newer canvas.

## Evidence and experiments

Research seeks decisive assumptions, mechanism-specific prior art and counterevidence. While research runs, everyone sees the stages, current activity and timestamped progress. Preliminary alternatives and excerpts appear in the left panel. This screen is read-only: add observations or changes after research in the idea studio. Technical provider diagnostics remain behind Developer mode.

Completed research is saved as a report and, where available, a canvas proposal. You decide whether that interpretation becomes a version. If the optional proposal cannot be prepared, the report is still retained; open a Test or Attack round to review it.

In **Evidence & tests**, add observations, source links, annotations or test results tied to an assumption. A supplied URL is a reference; it is not automatically fetched. Your results stay labeled as user-reported. Use a Test round to propose what the result changes, then review that proposal.

Missing direct evidence, missing nearest-prior-art coverage, stale research or unresolved decisive assumptions keep confidence low. Missing sources alone are not a reason to park an idea.

## History and export

**Decision history** compares field values, provenance, locks, assumptions, verdicts, experiments and answers. Restore creates a new version; fork creates a separate idea. Earlier rounds and versions can be loaded for reference.

**Export brief** downloads the current idea, loaded decisions and observations as JSON. It is a brief export, not a complete account backup; load older rounds first to include those decisions. Pitch output has a separate Markdown download.

Previous chat transcripts are never sent back to the model. A round receives the current canvas, structured decisions, rejected directions and a bounded selection of relevant evidence and recent user input.

## Your review

Report the idea/version, action, expected result and actual result. A useful first journey is: create an idea → research → review the research proposal → Sharpen or Shape → modify and accept → log a test → compare or fork a version.

Provider diagnostics remain behind **Settings → Preferences → Developer mode**. Ordinary views focus on findings and relevant limitations.

At your request, broad browser testing, further paid model/research runs and exhaustive provider checks were deferred to your review. Compilation/type checks passed; an earlier decision-workflow integration run and earlier AI tests also passed. This does not claim every external provider is operational or every idea produces good research. Google/GitHub authentication still requires enabling/configuring those providers in the Verdict Supabase project.
