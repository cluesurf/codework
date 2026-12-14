# 03. Binary trees

Allocate, traverse, and discard complete binary trees across a sweep of depths, exercising recursive heap allocation, garbage collection, reference counting, and ownership drop.

## Command-line interface

```text
<program> [max_depth]
```

- `max_depth`: integer depth (default `14`). Let `min_depth = 4`, `effective_max = max(min_depth + 2, max_depth)`, and `stretch_depth = effective_max + 1`.

## Standard algorithm

1. Define a heap-allocated binary tree node holding nullable `left` and `right` child references.
2. `make_tree(depth)`: return a leaf node when `depth == 0`, otherwise return an internal node with `make_tree(depth - 1)` on left and right.
3. `check_tree(node)`: return `1` for a leaf, otherwise `1 + check_tree(left) + check_tree(right)`.
4. Build and check a stretch tree of `stretch_depth`, then discard it.
5. Build `long_lived_tree` of depth `effective_max` and keep it alive until the end.
6. For `depth = min_depth; depth <= effective_max; depth += 2`:
   - `iterations = 1 << (effective_max - depth + min_depth)`
   - Loop `iterations` times, creating a fresh tree of `depth`, adding its `check_tree` sum to `total`, and discarding it.
   - Print `<iterations>\t trees of depth <depth>\t check: <total>`.
7. Check `long_lived_tree` and print its result.

## Required output

```text
stretch tree of depth <stretch_depth>	 check: <check>
<iterations>	 trees of depth 4	 check: <total>
...
long lived tree of depth <effective_max>	 check: <check>
```

## Validation rules

Exact line-for-line match against `check(d) = 2^(d + 1) - 1` across multiple depths (`6`, `10`, `12`).
