---
name: visual-communication
description: Explain ideas visually using SVG in chat, Mermaid or SVG in Markdown documentation, and HTML for interactive prototypes. Use for diagrams, architecture, workflows, comparisons, charts, timelines, visual explanations, UI/UX mockups, forms, dashboards, navigation and conceptual discussions whenever a visual materially improves understanding.
---

# Visual communication

Make the subject easier to understand, not merely more decorative. Work in the user's language. Choose the output by its intended use and the information it must convey.

## Select the format

| Purpose | Default |
| --- | --- |
| Visual explanation or discussion in chat | Standalone SVG, including for flows and architecture |
| Maintained Markdown documentation | Mermaid or SVG, depending on the trade-off |
| Interactive prototype | Self-contained HTML/CSS/JavaScript |

- In chat, default to SVG whenever a graphic adds value. Do not rely on native Mermaid or HTML rendering, an Agents Window or a special chat renderer. Provide the actual SVG file and show it inline if supported. Otherwise offer a clickable local file link or open it in an available preview. Never promise native inline rendering without evidence.
- In documentation, prefer Mermaid when its expressive power is sufficient and human-editable source, Git diffs and ongoing maintenance matter. Prefer embedded SVG when custom layout, precise spatial relationships, visual hierarchy, charts, UI mockups or greater graphical flexibility materially improve the result. Neither is mandatory for all documentation. Respect repository conventions and explicit user requests. Avoid maintaining two equivalent sources without a clear need.
- Use HTML with CSS and JavaScript for actual interaction, navigation, responsive behavior, or functional controls. Use local synthetic data and clearly label prototypes; do not connect live systems or introduce dependencies, external requests or persistent writes without approval.
- Do not force a visual into every answer. Plain text or a simple table is often better.

## Choose a pattern before reading samples

Use this compact ASCII index to select the layout. The sketches indicate structure, not final styling. Read only the matching sample(s) and relevant reference guide; do not load the entire example library. Adapt or combine patterns if the question warrants it. A short plain-text answer needs no sample.

| Need | Schematic | Source to open |
| --- | --- | --- |
| Compare options | `[A] [B] : same rows` | [Comparison](examples/comparison.svg) |
| Show change | `[Before] -> [After]` | [Before/after](examples/before-after.svg) |
| Process / decision | `A -> ? -> B / retry` | [Flow](examples/process-flow.svg), [narrow flow](examples/svg/narrow-flow.svg) |
| Dependencies | `App -> A, B -> shared` | [Tree](examples/dependency-tree.svg), [shared graph](examples/svg/shared-dependency.svg) |
| Containment | `Parent / Child A / Child B` | [Hierarchy](examples/component-hierarchy.svg) |
| System architecture | `[Client] -> [API : DB]` | [Architecture](examples/architecture.svg) |
| Timeline | `A: ==== / B:  ==== ` | [Timeline](examples/timeline.svg) |
| Category quantities | `A ### / B ######` | [Bar chart](examples/bar-chart.svg) |
| Trend / correlation | `y: /\/ or . : .` | [Chart selection](references/data-visualization.md) |
| Status summary | `9 done / 3 open / [###-]` | [Compact summary](examples/svg/compact-summary.svg), [metrics](examples/metrics-overview.svg) |
| Record detail | `Title / current state / history v` | [Detail](examples/svg/detail-view.svg) |
| List / management | `Search / filters / rows` | [Table](examples/svg/table-view.svg) |
| Edit / validation | `Label [field] / error / Save` | [Dialog](examples/svg/form-dialog.svg) |
| New UI skeleton | `Title / action / content` | [SVG template](templates/svg-boilerplate.svg) |
| Editable Markdown flow | `A -> ? -> B` | [Mermaid](examples/mermaid/review-flow.md) |
| HTML starting point | `Title / section / details v` | [HTML starter](templates/prototype-boilerplate.html) |
| Interactive search / filter | `[search] [filter v] -> rows` | [Filterable table](examples/html/filterable-table.html) |
| Interactive form | `Open -> [fields] -> Save/Cancel` | [HTML dialog](examples/html/form-dialog.html) |
| Interactive dashboard | `[period v] -> counts + bars` | [Dashboard](examples/html/dashboard.html) |

## Design for the question

- Identify the primary message, the audience and the relationship that matters. Remove elements that do not help answer the question.
- Establish a natural reading order. Align edges, labels and baselines; group related elements through proximity and spacing before adding borders. Keep typography restrained and consistent.
- Use neutral surfaces, one purposeful accent, and semantic colors only for meaningful states. Add labels or symbols so meaning does not depend on color alone. Avoid gradients, 3D effects and ornamental icons unless justified.
- Label arrows where their meaning is not obvious. Keep connectors clear of text and unrelated nodes. Use consistent node shapes, and differentiate boundaries or arrow types only when useful.
- For charts, label units, time range and series as needed. Use a zero baseline for bars, honest scales and proportional lengths. Distinguish missing data from zero. Never invent actual data. Mark examples as illustrative and cite relevant sources when using factual data.
- Prefer a compact visual with a short explanatory sentence to a crowded infographic. Split complex topics into separate views when necessary.
- In a normal chat answer, use small, focused SVG panels as part of the explanation: place the visual near the paragraph it supports; combine comparisons, flows, dependency maps, status summaries or before/after views when they answer distinct questions. Do not recreate an entire application screen merely to explain a concept. Match the intended chat width, avoid repeated titles or decorative containers, and keep the prose independently useful.

## Load task-specific references

For visual work, read the visual design guide and only the task-specific references and examples selected above. Do not load all samples by default:

- [Visual design](references/visual-design.md) — read for hierarchy, chat-sized layouts, contrast and composition.
- [SVG patterns](references/svg-patterns.md) — read for reusable compact graphics and composable building blocks.
- [UI/UX design and documentation](references/ui-ux.md) — mockups, roles, states, responsive design and preserving approved concepts.
- [Diagrams and comparisons](references/diagrams.md) — processes, architecture, relationships and timelines.
- [Data visualization](references/data-visualization.md) — chart selection, scales, units and data integrity.
- [Interactive prototypes](references/interactive-prototypes.md) — standalone HTML, functional controls and safe local testing.

## Generate standalone SVG

- Start from the [compact SVG patterns](references/svg-patterns.md) or the closest reference in the [diagram patterns](references/diagrams.md), [data patterns](references/data-visualization.md), or [UI mockups](references/ui-ux.md). Adapt and combine relevant patterns rather than copying irrelevant content.
- Produce valid UTF-8 XML; escape text and attribute values; include namespace, explicit dimensions, matching viewBox, title and description. Use simple SVG primitives and embedded CSS with semantic classes and compatible literal colors. Keep the background opaque and text legible across IDE themes.
- Choose dimensions according to content and actual display width. For narrow chats, design at approximately 360–480 px rather than scaling desktop diagrams; use a vertical layout or separate full-size preview if needed. Use a 4/8 px spacing rhythm. Use readable text (typically 14–16 px at intended display size). Wrap long labels with explicit text lines; enlarge the canvas rather than shrinking the text.
- Keep SVG passive and self-contained: no scripts, event handlers, foreignObject, external CSS, fonts, network resources or secrets.
- Discussion drafts belong in a permitted temporary/local preview location. Do not commit every chat visualization or modify application files just to show an idea.
- When documenting an approved visual, store it with the relevant Markdown and embed it using meaningful alt text and relative paths.

## Review and deliver

- Check factual content, XML, dimensions and references. Render the image using an available trusted viewer and inspect for clipping, collisions, contrast, arrow direction, missing glyphs and readability at intended display size. Verify numerical values and time scales; aim for WCAG AA text contrast. If rendering is unavailable, disclose that limitation.
- For Mermaid, keep source readable, validate syntax and preview where possible; see the [editable Markdown example](examples/mermaid/review-flow.md). For HTML, start from the [prototype examples](references/interactive-prototypes.md), test the relevant controls and confirm that the prototype has no unintended side effects.
- Use the [acceptance test catalog](tests/acceptance.md) when evaluating skill behavior or changing its examples. Distinguish asset validation from an actual Copilot test.
- Deliver the visual with a concise explanation, artifact link and any important assumptions. Distinguish drafts, approved concepts and implemented behavior. Follow repository authorization and review rules.
