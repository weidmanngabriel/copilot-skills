# Interactive prototypes

Use self-contained HTML, CSS and JavaScript when the user needs to try behavior, navigation, filters, forms, state changes or responsive layouts. A static SVG is preferable when no interaction is needed.

- Identify the specific interaction to review and the success criteria. Keep the prototype small and separate from application code; no production integration or new feature implementation is implied.
- Use semantic HTML, native inputs and buttons, local CSS, and minimal JavaScript only where necessary. Provide keyboard access, focus indication, labels and readable contrast. Reuse project design tokens where verified.
- Use synthetic in-memory data; no credentials, external resources, live endpoints, tracking, persistent writes or dependencies without approval. Avoid fake controls: implement the interactions you claim work; clearly mark out-of-scope controls.
- Show meaningful initial, success, empty, invalid and error states as relevant. Explain assumptions and limits. Test claimed interactions, keyboard behavior and relevant viewport sizes in an available browser.
- Deliver a local HTML file and instructions to open it; do not assume it renders inline in a normal IDE chat. Do not publish or commit temporary drafts unless requested or required. Preserve an agreed prototype or its relevant states in documentation as appropriate.

## Reference kit

Open the examples locally in a browser; GitHub source view is not an interactive preview. Copy only the relevant patterns. Each file embeds its own CSS (system light/dark theme), uses native controls and requires no packages or server.

- [Prototype boilerplate](../templates/prototype-boilerplate.html): neutral theme tokens, responsive layout, native disclosure.
- [Filterable table](../examples/html/filterable-table.html): combined search and filters, dynamic count, empty state and clear action.
- [Form dialog](../examples/html/form-dialog.html): native modal, date-range validation, cancel/Escape and temporary save.
- [Dashboard](../examples/html/dashboard.html): period selector, synchronized metrics and proportional bars.

Use a small shared state model in memory; derive displayed counts and charts from it rather than hard-coding separate values. Use textContent for dynamic text, explicit labels and focus styles, native form validation and accessible status messages. Do not add nonfunctional controls to simulate features. Honor system light/dark mode and test narrow and wide viewports. Never use live calls or persistent storage for a discussion prototype. When testing, follow the [acceptance cases](../tests/acceptance.md).
