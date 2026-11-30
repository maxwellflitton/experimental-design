# Containment

## What it is

An area of code is contained when what happens inside it stays inside it. You can change it, duplicate it, let it get messy or rewrite it wholesale, and nothing outside has to change or even notice.

In chess, a closed position on one side of the board works like this. While the pawns are locked, nothing that happens on that flank can open lines against your king on the other. You can leave it untidy and come back later, because the mess has nowhere to go. Once a pawn breaks through, the same untidiness becomes a liability everywhere.

Containment is what makes it safe to leave code in a state you wouldn't accept elsewhere. Duplication, rough edges and copy-pasted setup are cheap inside a contained area, because their cost is local. The same duplication spread across modules is expensive, because every copy sits next to code with its own reasons to change.

It matters most for moves that delay a decision. [Holding the Tension](../moves/holding-the-tension.md) only works if the thing being held can't spread while you wait. Containment also decides what the final change costs. A contained area can be rewritten in one sweep and reviewed by pattern. An uncontained one has to be negotiated file by file with every module it touched.

Containment has three parts:

- **Boundaries.** The area has an edge you can point to: a crate, a workspace, a directory, a test target. Code inside it is used through a narrow surface, or not used by anything outside at all.
- **One-way dependencies.** The area depends on the rest of the system, but the rest of the system does not depend on its internals. Test code is the classic case: it depends on everything and nothing depends on it.
- **A single source of truth at the edges.** Where the area has to agree with something outside, the agreement is generated from one place, not copied by hand.

## How to see it in a codebase

The networking and test layers in [Holding the Tension](../moves/holding-the-tension.md) show what containment looks like, and where it slips.

**Look for an edge you can name.** Each service's networking code lived in its own crate, with its end-to-end tests inline in the same modules. Shared helpers lived in one test-utilities crate, used only by tests. That gave the area a boundary someone could point at and say "the duplication lives in here".

**Check what a sweeping change touched outside the area.** This is the most direct test, and git answers it. The cull rewrote setup code across 166 files. In those same networking crates the handler code, the production code that the tests drive, was 7,347 lines before and 7,347 lines after. A change of that size that leaves the code next to it untouched means the area really was contained. The places where it was not are just as telling:

- The cull also had to reach into 70 test files in the services' core crates, which carried the same setup.
- 21 lines of production code changed, in a part of the system unrelated to tests.

Each is a spot where the boundary had leaked.

**Search for the repeated pattern outside the area.** If the boilerplate you are holding also shows up elsewhere, it has escaped. After the cull, the per-test seed-script call still appeared in 19 files in other layers and services that the refactor never touched. Those copies are outside the area being watched, so no churn signal covers them, and they will drift on their own.

**Check what the edges agree on, and how.** The TypeScript and Python clients are both generated from one OpenAPI spec that the server writes at build time. They can't drift apart without one of them failing to build or failing its tests, so the edge between the server and its clients is contained by construction. Compare the test configuration that each file declared for itself: twelve hand-written copies with eight different sets of values, four of which disagreed on whether the code was running in production. That edge was not contained, and it drifted.

**Check whether the area's churn can be read on its own.** A contained area changes for its own reasons, so its churn tells you about it and nothing else. When files mix concerns, their churn mixes too. In this codebase the end-to-end tests sit in the same files as the handlers. To see setup churn on its own, the files had to be parsed to separate setup lines from the rest. That is a sign the containment was at the module level, not the file level.

A quick checklist:

1. Can you name the boundary (crate, workspace, directory, test target)?
2. Does anything outside depend on the area's internals?
3. When the area had a big change, how much code outside it changed?
4. Does the pattern you are holding appear outside the boundary?
5. Where the area meets the rest of the system, is the agreement generated or hand-copied?
6. Can you measure the area's churn without it being mixed with something else's?
7. Can you at a high level understand what every part of the code does? If not then you're looking at a different concept called "fog of code". This position is not ideal if you want to refactor and reuse this code later.

The more of these come out the right way, the longer you can afford to leave the area untidy.

## Moves that use it

- [Holding the Tension](../moves/holding-the-tension.md): leaving duplication in place until the area settles is only safe if the duplication can't spread while you wait.
