---
name: visual-ux-documentation
description: Design, visualize and preserve UI/UX concepts with standalone SVG mockups by default, wireframes, screenshots and Markdown documentation. Use for new screens, forms, dashboards, tables, navigation, responsive layouts, user flows, UX reviews and requests to save an approved visual design.
---

# Visual UX documentation

Turn a UX requirement into a clear visual proposal that the user can review before implementation. Preserve the accepted visual design alongside its requirements so another developer or agent can reproduce it later. Work in the user's language.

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

## 3. Choose the right visual artifact

1. For static UI concepts, create a standalone SVG mockup by default. If an existing approved design can be exported, preserve that design rather than redrawing it.
2. If direct export is unavailable, reconstruct the reviewed layout faithfully as a self-contained SVG (preferred for editable static UI mockups), or PNG when an actual screenshot is more appropriate. Label reconstructed mockups honestly; they are not exact screenshots.
3. Follow the [visual-communication skill](../visual-communication/SKILL.md): use SVG for chat visuals; in maintained Markdown choose Mermaid when its editable source suffices, or SVG when precise layout and visual flexibility matter. Do not force detailed UI mockups into Mermaid.
4. If the project already has a suitable browser screenshot or rendering tool, reuse it. No new dependencies, external services, fonts or build changes are required for a basic SVG.

### Self-contained SVG recipe

- Use a root SVG with an XML namespace, explicit width/height, a matching viewBox, an accessible title and optional description.
- Draw the background, main surface, consistent rows and dividers with rectangles and paths. Use text elements for labels and values; align columns with shared coordinates.
- Use local/system font fallbacks and verified project colors. Escape XML text and attribute values. Keep labels and controls within their bounds; wrap or shorten long labels deliberately.
- Keep the artifact passive: no scripts, external resources, event handlers, embedded secrets or production data. Do not depend on unsupported browser HTML inside SVG.
- Use meaningful filenames, such as `feature-contact.svg`, `feature-overview.svg`, or `feature-mobile.svg`.

## SVG reference kit

Read [templates/svg-boilerplate.svg](templates/svg-boilerplate.svg) before generating a static mockup. Copy the structure and embedded styles into the output, not an external stylesheet dependency. Choose the closest reference:

- [Detail view](examples/svg/detail-view.svg): current state, tabs, clear primary action, secondary history.
- [Comparison table](examples/svg/table-view.svg): compact search/filter bar, one row per record, explicit statuses.
- [Form dialog](examples/svg/form-dialog.svg): labeled inputs, visible validation, disabled action in the invalid state.

These are generic visual references with fictional data, not feature requirements or branding mandates. Adapt labels, dimensions and design tokens to the target project. Do not copy unneeded UI elements.

### SVG output contract

- For static UI concepts, produce a real standalone `mockup.svg` (or named view files such as `overview.svg`, `detail.svg`, `dialog.svg`) rather than only explaining the design or pasting source code in chat. Provide links to the files and a short rationale.
- Use SVG as the default regardless of IDE; do not assume a special chat renderer or Agents Window. Open the file in an available SVG preview or browser for review.
- Use HTML only when working interactions or responsive behavior are material to the review; for maintained Markdown choose Mermaid or SVG according to readability, editability and visual needs. Static SVG controls illustrate states; they are not functional.
- Use a consistent 4/8 px spacing rhythm, typically 24 px outer padding, 24–28 px page titles, 16–18 px section headings, 14–16 px body text and 12 px secondary captions at a 1:1 desktop view. Adapt canvas size to content; do not shrink text to fit.
- Keep one main accent and semantic status colors. Prefer explicit text labels alongside symbols and color. Give related controls equal height, align table columns and text baselines, and leave enough width for real labels.
- Embed a small CSS style block with named semantic classes and a documented palette (see template). Prefer simple SVG properties and literal color fallbacks for renderer compatibility; if using CSS variables, verify them in the intended preview. No external CSS, fonts, JavaScript, foreignObject or network resources.

### Visual acceptance checklist

- [ ] Shows a meaningful screen, not a decorative diagram; primary question and next action are clear.
- [ ] Realistic synthetic data, distinct missing/error/unknown states where relevant, and correct role-specific actions.
- [ ] No text clipping, overlapping elements, crowded columns or unreadable labels; consistent padding, baseline and alignment.
- [ ] Text contrast is sufficient (aim for WCAG AA); status does not rely on color alone.
- [ ] Valid standalone XML/SVG, matching dimensions and viewBox, accessible title and description, no external resources or executable content.
- [ ] Rendered and visually inspected in a suitable viewer where possible; limitations reported if not possible.
- [ ] Design marked as draft or approved, not implemented; output linked and saved according to repository rules.

## 4. Review before saving

- Render the artifact with an available trusted local renderer or browser. Inspect the actual image at useful desktop and mobile viewing sizes for clipping, overlapping elements, missing glyphs, contrast, hierarchy and readability. Fix problems and render again.
- If rendering is unavailable, validate SVG/XML structure and paths as far as possible, and explicitly report that visual inspection was not possible. A successful file write is not proof of visual correctness.
- Compare the visual with the agreed requirements, including relevant roles, primary actions, state labels and sample data. Check that all mockup-specific decisions are clearly proposals unless approved.
- Iterate on feedback. Preserve the latest agreed design rather than accumulating obsolete versions; use Git history for previous variants.

## 5. Persist the result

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

## Example requests

- "Design the qualification management UI and show me the proposed views before implementation."
- "Preserve our agreed UX as SVG mockups and embed them in the feature documentation."
- "Review this form layout, propose a clearer mobile version, and document the visual changes."
