# Composable SVG patterns

Use the schematic pattern index in [SKILL.md](../SKILL.md) to choose examples before opening their source. Use these as source examples, not as a prescribed component system. SVG is a static image; draw only controls and states that are relevant. For interactive controls use HTML.

| Pattern | Reference | Use |
| --- | --- | --- |
| Metric and status | [Compact visual summary](../examples/svg/compact-summary.svg) | Counts, explicit state labels, denominator, progress |
| Aligned comparison | [Comparison](../examples/comparison.svg) | Same criteria and comparable values |
| Short vertical flow | [Narrow decision flow](../examples/svg/narrow-flow.svg) | Sequential steps, branching, retries |
| Shared dependency | [Shared dependency graph](../examples/svg/shared-dependency.svg) | Convergence and direct/transitive links |
| Architecture | [Architecture](../examples/architecture.svg) | Meaningful boundaries and interfaces |
| Before/after | [Before/after](../examples/before-after.svg) | Equal scope and a labeled change |
| Chart or timeline | [Bar chart](../examples/bar-chart.svg), [timeline](../examples/timeline.svg) | Quantities or duration |
| UI fragments | [UI kit](ui-ux.md) | Tabs, inputs, action hierarchy, table rows |

- Use a small set of native shapes (rect, circle, path, text, tspan). Keep the text selectable in SVG-capable viewers, XML-escaped and within allocated bounds. Avoid relying on emoji or unavailable icon fonts; use simple paths and visible labels.
- Use a common coordinate grid and explicit text baselines. Place connectors and markers away from text; route around unrelated shapes. Add arrowheads only to directed relationships; label their meaning.
- Combine building blocks in the same SVG only when they answer a common question; align margins and type sizes, separate with whitespace or a thin rule, omit unused symbols and styles.
- Derive chart geometry from values; do not guess lengths. Use the same scale across directly comparable elements. Keep important facts in the accompanying text or accessible title/description.
- Use an opaque background and embedded CSS or literal SVG presentation attributes. Avoid external files, scripts, foreignObject, remote images and fonts. Use the [design guide](visual-design.md) to choose size and contrast.
