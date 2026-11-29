# Diagrams

Every diagram in this book, with its source.

## Adding a diagram

1. Write `diagrams/<name>.dot`.
2. Run `./scripts/render-diagrams.sh`.
3. Embed it: `![alt text](img/diagrams/<name>.png)` (adjust the relative path from the page).
4. Commit both the `.dot` and the `.png`.

## Holding the Tension

![Holding the tension: boilerplate grows while churn is high, then is culled once it settles](img/diagrams/holding-the-tension.png)

Source: `diagrams/holding-the-tension.dot`
