export class ChainNode {
  value: string;
  next: ChainNode | null;

  constructor(value: string, next: ChainNode | null = null) {
    this.value = value;
    this.next = next;
  }
}

function createOrphanCycle(): void {
  const orphanA = new ChainNode("orphan-a");
  const orphanB = new ChainNode("orphan-b", orphanA);
  orphanA.next = orphanB;
}

export function verifyTracingCollection(): string {
  const head = new ChainNode("head", new ChainNode("middle", new ChainNode("tail")));
  createOrphanCycle();
  __collect();
  return head.next!.next!.value;
}

assert(verifyTracingCollection() == "tail");
