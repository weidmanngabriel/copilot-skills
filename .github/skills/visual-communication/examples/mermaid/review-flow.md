# Editable documentation example

When the source is maintained by humans and a standard flowchart is sufficient, use Mermaid in Markdown. This fictional process matches the review flow pattern; it is a separate example, not a second source to maintain for an actual feature.

```mermaid
flowchart TD
    draft[Draft] --> review{Approved?}
    review -->|Yes| publish[Publish]
    review -->|No| revise[Revise draft]
    revise --> review
```

The diagram shows a decision and a revision loop. If a reader's Markdown viewer cannot render Mermaid, the source and this explanation remain available. For chat use a standalone SVG such as [narrow flow](../svg/narrow-flow.svg).
