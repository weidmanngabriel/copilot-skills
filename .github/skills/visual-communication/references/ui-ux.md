# UI/UX design and documentation

Read this reference when designing or reviewing screens, forms, dashboards, navigation, responsive layouts and user flows. Follow the common format, SVG and review rules in [SKILL.md](../SKILL.md).

## 1. Understand the task before designing

- Read the repository's instructions, feature requirements, existing UI components, design tokens and branding guidance. Reuse established patterns rather than inventing a new design system.
- Identify the primary user, frequent task, most important information, next action and exceptional states. Separate confirmed requirements from assumptions. Challenge complexity that does not help the user complete the task.
- Prioritize present status and actionable information. Put history, audit details and infrequent actions behind a clearly labeled secondary view when appropriate. Choose the representation to fit the question: summary for a single record, comparison table for many records, timeline for temporal relationships only when valuable.
- Distinguish read-only and edit roles. A visual design does not grant permission, authorize implementation or replace server-side access checks.
- For substantial new features, show the proposal and collect feedback before implementing application changes. Apply the project's existing approval rules.

## 2. Design the visual proposal

- Create at least one meaningful visual for each materially different primary screen or flow. Add mobile or exceptional-state variants when the difference matters, not for decoration.
- Prefer a realistic UI mockup rather than an abstract box diagram. Use visible headings, real-looking labels, representative synthetic values, navigation, input fields, table headers, status labels and primary/secondary actions.
- Establish hierarchy with spacing, restrained typography, alignment and one clear primary action. Use consistent margins, compact labels, and sufficient whitespace; avoid excessive cards, colored boxes, ornamental icons or repeated headings.
- Use the project's verified typography, colors and component patterns. Use semantic colors sparingly for real statuses; never rely on color alone. Give errors, unknown values, empty states and permission differences distinct text or symbols. Do not treat an incomplete data retrieval as a negative business result.
- On desktop, favor compact scannable comparison tables with predictable alignment. On mobile, favor prioritized content, readable controls and deliberate scrolling; avoid scaling a dense desktop view down until it is unreadable.
- Show key interactions and state changes with a concise annotated flow or separate visual states. If interactivity is needed for a review, a self-contained local HTML prototype is an option; do not build application features or connect live services merely to demonstrate a concept.
- Clearly mark proposals as drafts, approved concepts as approved but not implemented, and genuine screenshots as screenshots. Use synthetic data. Do not invent business rules or mark open design details as approved.

## UI mockup reference kit

- [SVG boilerplate](../templates/svg-boilerplate.svg): embedded semantic styles and neutral fallback palette; adapt to verified project branding.
- [Detail view](../examples/svg/detail-view.svg): current state, tabs, clear primary action, secondary history.
- [Comparison table](../examples/svg/table-view.svg): compact search/filter bar, one row per record, explicit statuses.
- [Form dialog](../examples/svg/form-dialog.svg): labeled inputs, visible validation, disabled action in the invalid state.

Use real standalone files, such as `overview.svg`, `detail.svg` and `dialog.svg`. These examples are fictional, not business requirements. Use consistent controls and row heights, aligned text baselines, predictable margins, 24–28 px page titles, 16–18 px section headings, 14–16 px body text and readable secondary captions at intended display size. Static controls illustrate states; they are not functional. For actual interaction see [interactive prototypes](interactive-prototypes.md).

Export an existing approved design if available. Otherwise reconstruct it faithfully as SVG; use PNG when an actual screenshot is more appropriate. Label reconstructions honestly. Reuse existing rendering tools rather than adding dependencies.

## Review

Compare mockups to the agreed requirements: primary task, actions, permissions, roles, states, synthetic data, and responsive differences. Check that no labels are clipped and that hierarchy, contrast and alignment work at intended desktop/mobile sizes. Treat unapproved design decisions as proposals. Iterate on feedback and preserve the latest agreed design rather than accumulating obsolete variants.

## Preserve approved work

- During discussion, use temporary/local previews; persist the agreed design only when requested or required by repository rules. Do not commit every visual draft.

- Follow the repository's documentation structure. Prefer an existing feature document; otherwise use `docs/features/<feature>-ux.md` if consistent with the project. Place images in its adjacent `assets/` directory.
- Embed each visual directly in Markdown with meaningful alt text and relative paths, not just links. Add a short explanation of the important interaction, design status, assumptions, and open questions.
- Link from the feature index and the relevant work item when one exists and the user has authorized issue updates. Keep the issue's existing requirements and metadata intact; avoid copying entire requirements into multiple documents.
- Keep documentation assets out of public application builds. Never save live personal data, credentials or sensitive screenshots. Follow repository authorization, review, branch, merge and deployment rules.
- Read back modified files and confirm the links point to the committed artifacts. Report what was saved, what was verified, and any remaining limitations. Do not claim implementation or deployment from documentation changes.

Example Markdown embedding:

```markdown
## Contact detail

![Contact detail showing current status and a secondary history section](assets/feature-contact.svg)

The primary view answers the frequent question first. History opens on demand.
Status: approved design, not yet implemented.
```
