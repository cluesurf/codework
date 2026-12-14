type Node = { string value, Mutable.t(option(Node)) next }

function Node makeNode(string value, option(Node) next) {
  { value: value, next: Mutable.make(next) }
}

function void buildOrphanCycle() {
  orphanA = makeNode("orphanA", { none });
  orphanB = makeNode("orphanB", { some: orphanA });
  orphanA.next.set({ some: orphanB });
}

tail = makeNode("tail", { none });
middle = makeNode("middle", { some: tail });
head = makeNode("head", { some: middle });
buildOrphanCycle();

// Opa's runtime tracing GC reclaims the unreachable orphanA <-> orphanB cycle.
tailValue = match (head.next.get()) {
  case { some: m }:
    match (m.next.get()) {
      case { some: t }: t.value
      case { none }: ""
    }
  case { none }: ""
};
println(tailValue);
