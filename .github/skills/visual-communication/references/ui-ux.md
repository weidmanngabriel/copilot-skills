# UI/UX design and documentation

Select examples from the [pattern index](../SKILL.md).

- Read project requirements, existing UI components, verified design tokens and branding. Reuse established patterns. Identify the primary user, frequent task, key information, next action and exceptional states. Separate confirmed requirements from assumptions; challenge unnecessary complexity.
- Prioritize present status and actions; keep history and infrequent actions secondary when appropriate. Distinguish read-only and edit roles. Mockups do not authorize implementation or replace server-side access checks. Obtain required approvals before application changes.
- Show each materially different primary view or flow, with relevant mobile or exceptional states. Use realistic synthetic labels, values, inputs and navigation. Give errors, missing/unknown values, empty states and permission differences explicit labels; incomplete retrieval is not a negative business result.
- Use one clear primary action, consistent control and row heights, readable typography (desktop titles 24–28 px, section headings 16–18 px), compact aligned tables and deliberate mobile scrolling. Static controls illustrate states; use [HTML](interactive-prototypes.md) when actual interaction matters.
- Preserve an export of an existing approved design if available. Otherwise reconstruct faithfully as SVG, or use PNG for a genuine screenshot. Label reconstructions accurately.
- Check roles, primary task, actions, data and responsive states against requirements. Iterate on feedback; preserve the latest agreed design rather than accumulating obsolete variants.

## Preserve approved work

- Follow the project's documentation structure. Prefer an existing feature document; otherwise use a suitable feature UX Markdown file and adjacent assets directory. Add a short explanation of interaction, status, assumptions and open questions.
- Link from feature index or work item when appropriate and authorized. Keep issue requirements and metadata intact; avoid duplicate requirements. Keep documentation assets out of public application builds where required. Read back saved files and links.
