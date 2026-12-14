// AssemblyScript's incremental collector reclaims cyclic references via __collect().
export class CycleNode {
  label: string;
  next: CycleNode | null = null;

  constructor(label: string) {
    this.label = label;
  }
}

export function buildAndCollectCycle(): i32 {
  let first: CycleNode | null = new CycleNode("a");
  let second: CycleNode | null = new CycleNode("b");
  first.next = second;
  second.next = first;
  first = null;
  second = null;
  __collect();
  return 2;
}

assert(buildAndCollectCycle() == 2);
