# Interactive prototypes

Use self-contained HTML, CSS and JavaScript when the user needs to try behavior, navigation, filters, forms, state changes or responsive layouts. A static SVG is preferable when no interaction is needed.

- Identify the specific interaction to review and the success criteria. Keep the prototype small and separate from application code; no production integration or new feature implementation is implied.
- Use semantic HTML, native inputs and buttons, local CSS, and minimal JavaScript only where necessary. Provide keyboard access, focus indication, labels and readable contrast. Reuse project design tokens where verified.
- Use synthetic in-memory data; no credentials, external resources, live endpoints, tracking, persistent writes or dependencies without approval. Avoid fake controls: implement the interactions you claim work; clearly mark out-of-scope controls.
- Show meaningful initial, success, empty, invalid and error states as relevant. Explain assumptions and limits. Test claimed interactions, keyboard behavior and relevant viewport sizes in an available browser.
- Deliver a local HTML file and instructions to open it; do not assume it renders inline in a normal IDE chat. Do not publish or commit temporary drafts unless requested or required. Preserve an agreed prototype or its relevant states in documentation as appropriate.
