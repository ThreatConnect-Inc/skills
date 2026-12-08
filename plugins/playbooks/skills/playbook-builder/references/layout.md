# Playbook layout (job positions)

Defaults for placing jobs so the Designer graph reads at a glance. _Status: untested convention. Treat the numbers as a starting point, not a grid._ The exact JSON field names for a job's position are not recorded here: read them from a fetched playbook before writing any.

## When to apply

- Apply when building a new playbook, when placing newly added jobs, or when the user asks for a re-layout.
- **Never re-arrange a layout the user arranged by hand.** When reviewing an existing layout, spacing is not a finding. Accept any spacing if no steps overlap, no link passes behind a step, each iterator sits above its loop, and a reader can tell which steps belong to which iterator.

## Grid and main path

- About 300px between columns and 120px between rows; drift of about 20px is fine.
- The main path runs left to right on one row. Most links are straight, 300px right at the same height.
- A path that moves down steps down one row (120px) at the next column.

## Branching (If/Else, Pass and Fail)

- Pass continues straight along the main row. Fail drops one or two rows at the next column.
- In a setup chain the happy path may step down a row per node, with each failure alert continuing straight along the row the path just left.
- When one step feeds several branches, give each branch its own row, 120px apart, at the same column. Run each left to right and put a branch's failure or note step one row below it.
- Converge branches on one end or merge step at the right of the lowest row. Pass and Fail branches must not cross before that point.
- Parallel chains that never rejoin (for example a case-artifact chain and an attribute-update chain after one scoring step) need no merge: one row each, left to right, no crossings.

## Iterators and loops

- The iterator sits on a header row, directly above its loop, within one column of the loop's first step. Its body is grouped below it, so a reader can tell which steps it contains.
- Single-step loop: hang the step about 290px below the iterator, so the link in and the return link are near-vertical and both visible.
- Consecutive loops: chain the iterators along the header row, with the loop-done link going right about 250 to 330px to the next iterator.
- Many-step loop: give the body its own band of rows below the iterator, starting under it. If the body is wide, move the iterator over it rather than leaving it far from the body. Branches inside the body follow the branching rules above.
- The end step of the loop returns to the iterator. Leave room so the return link (which may run diagonally) passes behind no step, and check this when the body has more than one row.
- An outer loop's iterator sits above the start of its region, with its end step at the right of the region.

## Check before pushing

No two jobs overlap; no link runs behind a job; every iterator has all three links visible (in, between steps, return); Pass and Fail do not cross before the merge.
