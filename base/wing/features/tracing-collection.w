class Node {
  pub label: str;
  pub var next: Node?;
  new(label: str) {
    this.label = label;
    this.next = nil;
  }
}

let makeOrphanCycle = () => {
  let orphanA = new Node("orphanA");
  let orphanB = new Node("orphanB");
  orphanA.next = orphanB;
  orphanB.next = orphanA;
};

let head = new Node("head");
let middle = new Node("middle");
head.next = middle;
middle.next = new Node("tail");
makeOrphanCycle();
assert(head.next?.next?.label == "tail");
