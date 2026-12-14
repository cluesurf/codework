# Nix uses a tracing garbage collector that preserves reachable graphs
# and automatically reclaims unreachable values including local cyclic thunks.
let
  head = {
    value = "head";
    next = {
      value = "middle";
      next = {
        value = "tail";
        next = null;
      };
    };
  };
  discardedCycle =
    let
      orphanA = { name = "a"; peer = orphanB; };
      orphanB = { name = "b"; peer = orphanA; };
    in
    orphanA.name == "a";
in
assert discardedCycle;
assert head.next.next.value == "tail";
{
  tailValue = head.next.next.value;
}
