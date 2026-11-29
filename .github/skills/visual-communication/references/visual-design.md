# Visual design

Start with the user's question and the main takeaway. Use the smallest visual that conveys it. A useful explanation can combine ordinary prose and a small diagram; it need not resemble a full application.

## Hierarchy and composition
- Put the key result, decision or relationship first. Use a short descriptive title only when the surrounding text does not already supply it. Avoid repeating text inside the visual.
- Group related information with whitespace, alignment and a shared baseline. Use borders only for meaningful boundaries; prefer a simple divider to nested cards. Use one restrained accent for the main focus and semantic colors for actual states. Pair colors with text or symbols.
- Use a consistent 4/8 spacing rhythm, 16–24 px margins, 14–16 px body labels and 12–14 px secondary labels at the actual display size. Prefer readable system fonts. Use clear contrast (WCAG AA for normal text, 3:1 for meaningful non-text marks).
- Choose the layout for the communication channel, not the screen resolution of the author's editor. For narrow chats, design at approximately 360–480 CSS px (or the actual known width). Favor stacked layouts, short labels, vertical flows and direct labeling. Do not merely shrink a 960 px desktop mockup. At 360 px width, a 720 px SVG with 14 px text displays as 7 px text. Design a compact alternative or offer a full-size preview.
- For desktop UI review, larger canvases are legitimate; link a full-size version and create a separate narrow variant when relevant. Do not sacrifice completeness just to fit the chat.
- Render at both intended width and a narrower width when available. Inspect text, paths, edge padding and contrast; do not confuse valid XML with legibility.

## Select and combine
Use [SVG patterns](svg-patterns.md) for individual building blocks, [diagrams](diagrams.md) for relationships, [data visualization](data-visualization.md) for numerical graphics and [UI/UX](ui-ux.md) for application concepts. Do not use every available pattern at once. Prefer one graphic per distinct question; the prose should remain useful when the image cannot render.

## Delivery
Give the user the actual visual (inline if the client supports it), a usable local preview link otherwise, and a concise text explanation. Never assume chat rendering merely because the file opens in an editor. Use temporary files in an allowed location for discussion; persist agreed material only according to project rules.
