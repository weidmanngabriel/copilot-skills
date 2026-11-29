# Diagrams and comparisons

Choose the closest reference pattern or combine a few into a compact visual explanation:

| Pattern | When to use it |
| --- | --- |
| [Process flow](../examples/process-flow.svg) | Sequence, branches, retries |
| [Timeline](../examples/timeline.svg) | Dates, durations, overlap |
| [Comparison](../examples/comparison.svg) | Options with equivalent criteria |
| [Dependency tree](../examples/dependency-tree.svg) | Direct and transitive dependencies |
| [Architecture](../examples/architecture.svg) | Interfaces and system boundaries |
| [Before/after](../examples/before-after.svg) | Changes in structure or design |
| [Component hierarchy](../examples/component-hierarchy.svg) | Parent-child containment |
| [Narrow decision flow](../examples/svg/narrow-flow.svg) | Chat-sized vertical branch and retry |
| [Shared dependency](../examples/svg/shared-dependency.svg) | Multiple paths converge on one node |
| [Mermaid in Markdown](../examples/mermaid/review-flow.md) | Editable documentation source |

For format selection, follow [SKILL.md](../SKILL.md): SVG in chat, Mermaid or SVG in maintained Markdown.

- Choose the relationship before the layout: sequence, branching decision, hierarchy, dependency, boundary, or time. Use consistent shapes for equivalent concepts and label interfaces and ambiguous arrows.
- For process flows, show meaningful branches and termination or retry conditions; use clear direction and avoid crossings. For architecture, distinguish components, trust or deployment boundaries and actual versus proposed links; do not invent topology.
- For timelines, use a shared time scale, distinguish milestones from durations, and make overlap and dependencies clear. Mark estimated dates as estimates.
- For comparisons, align equivalent dimensions and use shared units; keep labels visible and avoid implying rankings without evidence. For before/after, preserve scope, scale and sample data, and label proposals explicitly.
- In dependency diagrams, declare the direction (for example, A depends on B), distinguish direct from transitive links, and show shared nodes as a graph rather than pretending they are independent tree nodes. Mark unknown or optional dependencies where relevant.
- For hierarchies, use containment lines, not execution arrows. Keep sibling levels aligned. Use separate views for dependencies and containment when combining them would obscure the meaning.
- Mermaid is useful when a readable source and maintainability outweigh custom layout. Prefer simple IDs, meaningful labels, and minimal styling; use the project's renderer and supported syntax. SVG is appropriate when spatial layout, annotations or polished visual hierarchy add value. Do not maintain equivalent versions unnecessarily.
- Check each relationship against the source; verify arrow directions, labels, branch coverage, dates, and layout.
