type Node = {
  value : Text;
  var next : ?Node;
};

let tail : Node = { value = "tail"; var next = null };
let middle : Node = { value = "middle"; var next = ?tail };
let head : Node = { value = "head"; var next = ?middle };

// Allocate a cyclic orphan graph in an inner scope; Motoko's tracing GC
// reclaims cyclic unreachable objects automatically once out of scope.
do {
  let orphanA : Node = { value = "orphanA"; var next = null };
  let orphanB : Node = { value = "orphanB"; var next = ?orphanA };
  orphanA.next := ?orphanB;
};

let reachableTail : Text = switch (head.next) {
  case (?mid) {
    switch (mid.next) {
      case (?last) { last.value };
      case (null) { "" };
    }
  };
  case (null) { "" };
};

assert (reachableTail == "tail");
