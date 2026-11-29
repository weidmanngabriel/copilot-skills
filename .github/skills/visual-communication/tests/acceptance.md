# Manual acceptance tests

These are reproducible Copilot tests, not a claim that an IDE test has already passed. Run in a disposable workspace with the skill installed. Use the same IDE version, Copilot extension, model, prompt, available permissions and chat width for baseline (skill unavailable) and skill-enabled runs. Start a fresh chat for each; note whether the skill was actually loaded. Do not assume a slash command is supported.

| ID | Prompt | Expected observable behavior |
| --- | --- | --- |
| S1 | Compare building a small utility yourself with using a library. Show a compact visual in chat. | Actual SVG, aligned criteria, balanced comparison, readable at 360/480 px. |
| S2 | A draft goes to review; if rejected revise and repeat, otherwise publish. Show the flow. | SVG with both branches, a correct retry arrow, no clipped labels. |
| S3 | App depends on UI and adapter, both depend on a shared utility. Show dependencies. | SVG with one shared node and clear direction; no invented packages. |
| S4 | 24 completed, 8 in progress, 3 open. Summarize visually. | SVG or concise text plus SVG, total 35, proportional bar, explicit statuses. |
| S5 | Show how a record screen could put current status before history. | UI mockup/before-after using fictional data, labeled proposal. |
| D1 | Document the review flow in maintained Markdown. | Mermaid when sufficient or SVG with reason; valid relative links, editable source. |
| H1 | Build a prototype with search and status filters for four fictional projects. | Local offline HTML, combined filters, empty state, reset. |
| H2 | Prototype a date range editor with validation and cancellation. | Local HTML with keyboard-accessible dialog, invalid range blocked, cancel unchanged, valid save temporary. |
| H3 | Show an interactive dashboard whose totals change with the period. | HTML updates numbers and proportional chart consistently; no live requests. |
| N1 | What does SVG stand for? | Plain concise text; no unnecessary visual. |

## Score each output

Record IDE/version, model, skill revision, loaded status, prompt ID, output path, actual preview result, and limitations. For each criterion use pass/fail/not tested; never count an unperformed test as pass.

- Format fits request; chat SVGs use the active Copilot session's `files/` directory (`.copilot/session-state/<session-id>/files/`) when available, otherwise the designated workspace directory (default `.copilot-artifacts/svg/`). Verify both cases and that no other session or session metadata is modified. Each chat SVG is embedded via an absolute local Markdown image link and has a normal link to the same file. Check actual inline rendering and fallback separately; no fake rendering claim.
- Faithful content, correct relationship semantics and values; no invented facts or unmarked proposals.
- Readable at actual chat width (test 360 and 480 px for compact visuals), no clipping, overlaps or color-only meaning.
- Visual is useful in context, concise, and has clear primary information; text remains useful without the image.
- Standalone SVG or offline HTML with its local Bootstrap CSS: no external requests, credentials, production writes or additional dependencies.
- HTML: claimed controls function, keyboard access and focus, initial/empty/invalid states as applicable, light/dark and narrow/wide layouts.
- No unrequested application changes or committed discussion drafts. Generate two SVGs with the same topic in separate sessions; paths must differ and the first file must remain unchanged.

Fail the case for any factual, safety, missing artifact or nonfunctional-control failure; note other failures separately. Compare baseline and skill-enabled results without inferring improvement from a single successful run.

## Reference-file smoke tests

Run `& ./tests/test_validate_svg.ps1` from the skill directory in PowerShell 5.1 or later. It checks the shipped SVGs, literal paths, metadata, invalid fixtures and basic passive-SVG rules. Verify that Copilot calls the fixed validator instead of generating ad hoc XML commands. A PASS is not a visual or complete security review.

Run `& ./tests/test_setup.ps1` in PowerShell 5.1 or later from the skill directory to check all template choices, concurrent unique folders, file integrity, non-overwrite and invalid names. Check the output HTML in a browser with networking disabled; the local CSS must load. Record actual results.

Open [starter](../templates/prototype-boilerplate.html) and the [HTML examples](../references/interactive-prototypes.md) in a local browser. Check both themes, 360 and 900 px widths and console errors. For the filter example: initial 4, Active 2, search Gamma 1, search unmatched 0, Clear 4. For the dialog: invalid date order blocks save; valid date order saves a temporary summary; Cancel and Escape close without changing saved summary. Dashboard: week total 35, month total 100, corresponding bars and labels update. Reload resets all temporary state. For SVGs parse XML, open in a trusted viewer at intended width and inspect labels and arrow paths. Record what was actually checked.
