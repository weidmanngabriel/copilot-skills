# Interactive prototypes

Use the existing Bootstrap 5.3.9 CSS and standard HTML/JavaScript. No npm, build, CDN, Bootstrap JS or Popper. Do not read or regenerate the minified CSS; copy it unchanged.

## Start a prototype

With permission to create files, prefer the current Copilot session's `files/` directory as the existing output parent for discussion prototypes, following the [session rules](../SKILL.md#chat-svg-delivery). If unavailable, use an authorized local output directory outside application code. From the skill directory run (replace the example parent with the actual directory):

```powershell
& ./scripts/new-prototype.ps1 -OutputParent 'C:\Temp\mockups' -Name review -Template table
```

Run in Windows PowerShell 5.1 or PowerShell 7+ (`pwsh`). Choose the actual existing output parent. Templates: `starter`, `table`, `dialog`, `dashboard`. Each call creates a fresh GUID-suffixed directory without overwrite, even in parallel sessions, and prints its index.html path. Never reuse or overwrite another prototype; iterate on the current session's own file only. If PowerShell is unavailable, manually create a new unique directory, copy the selected HTML as index.html and the local templates/bootstrap directory beside it; change the examples' ../../templates/bootstrap/ href prefix to bootstrap/. Keep the MIT license with the CSS. For a single-file delivery, inline the local CSS mechanically (preserve license); never generate it in chat.

## Build

- Edit only the task-specific markup and interactions in the copied file. Use Bootstrap classes: `container`, `row g-3`, `col-sm`, `card card-body`, `btn btn-primary`, `btn btn-outline-secondary`, `form-label`, `form-control`, `form-select`, `table table-hover`, `table-responsive`, `badge text-bg-success`, `alert alert-info`, `progress progress-bar`, `d-flex gap-2`. Prefer standard controls; native details/dialog and minimal JavaScript for interaction. Do not use Bootstrap JS-dependent attributes as if they work.
- Preserve the system color theme setup; use verified project tokens if needed, minimal local overrides. Semantic HTML, explicit labels, visible focus, native validation, accessible status messages. Use textContent for dynamic text.
- Use synthetic in-memory state; derive counts and charts from the same data. No credentials, tracking, live calls or persistent storage. Implement claimed interactions, mark out-of-scope controls; show relevant empty, invalid and error states.
- Test keyboard access, focus, controls and narrow/wide layouts in both themes. Reload resets temporary state. Link the generated index.html (keep the CSS beside it). GitHub source view is not an interactive preview. Save agreed artifacts only as authorized; see [acceptance tests](../tests/acceptance.md).
- For version and provenance see [local Bootstrap asset](../templates/bootstrap/README.md).
