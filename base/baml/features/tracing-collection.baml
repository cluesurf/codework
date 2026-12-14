class ChainNode {
  value: string
  next: ChainNode?
}

function buildOrphanCycle() -> void {
  let orphanA = ChainNode { value: "orphanA", next: null };
  let orphanB = ChainNode { value: "orphanB", next: orphanA };
  orphanA.next = orphanB;
  // Neither node escapes this frame; the tracing GC reclaims the cycle.
}

function tailValue(node: ChainNode) -> string {
  match (node.next) {
    null => node.value,
    let nextNode: ChainNode => tailValue(nextNode),
  }
}

function main() -> void {
  let tail = ChainNode { value: "tail", next: null };
  let middle = ChainNode { value: "middle", next: tail };
  let head = ChainNode { value: "head", next: middle };
  buildOrphanCycle();
  log.info(tailValue(head));
}
