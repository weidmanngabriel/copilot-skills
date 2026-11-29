# Diagrams and comparisons

Choose the layout and sample from the [pattern index](../SKILL.md).

- Choose the relationship first: sequence, decision, hierarchy, dependency, boundary or time. Use consistent shapes for equivalent concepts and label interfaces.
- Process: show branches, termination and retries. Architecture: distinguish components, trust/deployment boundaries and actual versus proposed links; never invent topology.
- Timeline: use a shared time scale, distinguish milestones and durations, show overlap and dependencies, mark estimated dates.
- Comparison: align equivalent criteria and units, avoid unsupported rankings. Before/after: preserve scope, scale and sample data; label proposed changes.
- Dependencies: declare arrow direction, distinguish direct and transitive links, show shared nodes once; mark unknown or optional links. Hierarchies: use containment lines rather than execution arrows, align sibling levels. Separate relationship types if combining obscures meaning.
- Mermaid: readable IDs, meaningful labels, minimal styling and syntax supported by the project's renderer.
- Verify branch coverage, arrow directions, dates and relationships against source facts.
