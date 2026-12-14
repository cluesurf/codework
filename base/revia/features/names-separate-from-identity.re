re 0.1 canonical
unit @identity_demo

// Both @add_one and @increment point to one content-addressed definition UID.
fn %u000001: uid("add00000000000000000000001"): @add_one(%x: int) -> int {
  literal %u000002: uid("add00000000000000000000002"): int = 1
  return %u000003: uid("add00000000000000000000003"): int.add(%x, %u000002)
}

alias @increment = uid("add00000000000000000000001")
