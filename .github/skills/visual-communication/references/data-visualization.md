# Data visualization

Use [bar chart](../examples/bar-chart.svg), [metrics overview](../examples/metrics-overview.svg) and [compact summary](../examples/svg/compact-summary.svg) as neutral references. Follow the common SVG and review rules in [SKILL.md](../SKILL.md).

| Question | Preferred form |
| --- | --- |
| Compare categories | Bar chart, horizontal when labels are long |
| Change over time | Line chart, with real time spacing |
| Relationship between measures | Scatter plot |
| Composition of a whole | Stacked bar, or pie for a few meaningful parts |
| Exact values | Table, or labels on a simple chart |

- Label units, source, time range, series and relevant denominators. Distinguish actual, estimated and illustrative values; never invent actual data. Distinguish missing values from zero.
- Use proportional geometry and consistent scales; bars start at zero. If a line chart uses a narrower scale, label it clearly. Avoid misleading 3D, dual axes, and decorative effects.
- For compact status summaries, show the most important counts with labels, denominator and time scope as needed. Use a proportional segmented bar only for mutually exclusive categories with a known total; show partial or unknown coverage explicitly. Do not introduce a chart when a single number and label suffice.
- Use direct labels where practical and restrained color. Highlight only meaningful differences. Do not encode meaning by color alone. Preserve units and precision when transforming data.
- For comparisons across multiple panels, use the same scale when the purpose is comparison. Verify coordinates, bar lengths, totals, labels and date spacing against the source values before delivery.
