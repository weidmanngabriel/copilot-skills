# Copilot Skills

Reusable agent skills for GitHub Copilot and compatible coding agents.

## Visual communication

[visual-communication](.github/skills/visual-communication/SKILL.md) helps agents explain ideas through:

- SVG for chat diagrams, comparisons, charts and UI mockups.
- Mermaid or SVG for maintainable Markdown documentation.
- Local Bootstrap-based HTML for interactive prototypes.

Copy the entire `.github/skills/visual-communication/` directory into the same location in your project. Use a Copilot client that supports agent skills, or ask a compatible agent to read `SKILL.md` explicitly. Ask for a visual in ordinary language, for example: "Show the dependencies between these modules as a compact diagram."

The skill selects relevant examples from its schematic index. Bootstrap CSS is bundled locally; no packages need to be installed. The optional PowerShell [setup script](.github/skills/visual-communication/references/interactive-prototypes.md) creates a fresh isolated prototype folder with its own CSS and license. Chat SVGs are saved as uniquely named local files and embedded directly with Markdown image links, with a normal file link as fallback. Prefer the active Copilot session's `.copilot/session-state/<session-id>/files/` directory for temporary visuals (actual location varies by client). If unavailable, fall back to the designated workspace artifact directory (`.copilot-artifacts/svg/` for SVGs by default). Inline rendering depends on the client. A read-only [SVG validator](.github/skills/visual-communication/scripts/copilot-validate-svg.ps1) checks generated files using PowerShell 5.1+; no extra modules.

[SVG template](.github/skills/visual-communication/templates/svg-boilerplate.svg) · [HTML template](.github/skills/visual-communication/templates/prototype-boilerplate.html) · [Examples](.github/skills/visual-communication/examples) · [Acceptance tests](.github/skills/visual-communication/tests/acceptance.md)

## Future improvement

- If click-through mockups and interactive prototypes become a larger focus, consider bundling the official, version-pinned Bootstrap JavaScript locally and loading it only when needed (e.g. for tabs, dropdowns and collapsible navigation). This could reduce custom interaction code. Currently the skill uses Bootstrap CSS and vanilla JavaScript only. Review security and any additional dependencies (including Popper for the full bundle) before adoption; keep prototypes offline. Not implemented.
