# Diagrams and comparisons

Use [process flow](../examples/process-flow.svg) and [timeline](../examples/timeline.svg) as reference patterns. For format selection, follow [SKILL.md](../SKILL.md): SVG in chat, Mermaid or SVG in maintained Markdown.

- Choose the relationship before the layout: sequence, branching decision, hierarchy, dependency, boundary, or time. Use consistent shapes for equivalent concepts and label interfaces and ambiguous arrows.
- For process flows, show meaningful branches and termination or retry conditions; use clear direction and avoid crossings. For architecture, distinguish components, trust or deployment boundaries and actual versus proposed links; do not invent topology.
- For timelines, use a shared time scale, distinguish milestones from durations, and make overlap and dependencies clear. Mark estimated dates as estimates.
- For comparisons, align equivalent dimensions and use shared units; keep labels visible and avoid implying rankings without evidence.
- Mermaid is useful when a readable source and maintainability outweigh custom layout. Prefer simple IDs, meaningful labels, and minimal styling; use the project's renderer and supported syntax. SVG is appropriate when spatial layout, annotations or polished visual hierarchy add value. Do not maintain equivalent versions unnecessarily.
- Check each relationship against the source; verify arrow directions, labels, branch coverage, dates, and layout.
