export class Node {
  value: string;
  next: Node | null;

  constructor(value: string, next: Node | null = null) {
    this.value = value;
    this.next = next;
  }
}

const head: Node = new Node("head", new Node("middle", new Node("tail")));

function buildOrphanCycle(): WeakRef<Node> {
  const orphanA: Node = new Node("orphanA");
  const orphanB: Node = new Node("orphanB", orphanA);
  orphanA.next = orphanB;
  return new WeakRef<Node>(orphanA);
}

const orphanRef: WeakRef<Node> = buildOrphanCycle();
// ArkCompiler tracing GC retains `head` while reclaiming the unreachable orphan cycle.
console.log(head.next?.next?.value, orphanRef.deref() === undefined);
