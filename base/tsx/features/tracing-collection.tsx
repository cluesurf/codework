interface ChainNode {
  readonly value: string;
  next?: ChainNode;
}

const head: ChainNode = {
  value: "head",
  next: { value: "middle", next: { value: "tail" } },
};

function createOrphanCycle(): WeakRef<ChainNode> {
  const orphanA: ChainNode = { value: "orphanA" };
  const orphanB: ChainNode = { value: "orphanB", next: orphanA };
  orphanA.next = orphanB;
  return new WeakRef(orphanA);
}

export const orphanReference = createOrphanCycle();
console.log(head.next?.next?.value, orphanReference.deref() !== undefined);
