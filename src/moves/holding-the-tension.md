# Holding the Tension

<!-- STUB: author to write -->

## The story

<!--
Timeline to write up, in order. At each step: what was known then.
1. JavaScript client only
2. WebSockets added
3. Switch to OpenAPI for the HTTP layer
4. Pub-sub
5. Webhooks
6. Database end-to-end tests
7. Python client
8. Dynamic C library, because the Python client could not use WASM pub-sub
9. CI run time and stability problems
Uncertainties to list up front: more clients? more databases? CI shape?
-->

![Holding the tension: boilerplate grows while churn is high, then is culled once it settles](../img/diagrams/holding-the-tension.png)

## The position

*What has to be true before this move is sound.*

1. The area is contained (its own workspaces; nothing bleeds out).
2. The steps are predictable and dull (set up a database, connect, start a process, mount).
3. Assertions pin the behaviour, so a refactor can leave them untouched.
4. There is a churn signal someone is watching.

## The signal

*What you watch, and what it looks like when it is time.*

## The trigger

## What it cost, and what it saved

## Where it fails

## Related

- [Churn Signals](../concepts/churn-signals.md)
- [Containment](../concepts/containment.md)
- [Overextension](../traps/overextension.md)
