// AssemblyScript has no `unsafe` block keyword; unchecked linear-memory access is
// scoped explicitly with the `unchecked(expr)` intrinsic instead of checked indexing.
export function readUnchecked(items: StaticArray<i32>, index: i32): i32 {
  return unchecked(items[index]);
}

const items: StaticArray<i32> = [10, 20, 30];
assert(readUnchecked(items, 2) == 30);
// Outside `unchecked(expr)`, `items[5]` performs a bounds check and traps at runtime.
