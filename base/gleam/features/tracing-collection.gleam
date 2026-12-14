import gleam/list

pub type Chain {
  End(value: String)
  Link(value: String, next: Chain)
}

@external(erlang, "erlang", "garbage_collect")
fn run_garbage_collect() -> Bool

pub fn demo() -> String {
  let head = Link("head", Link("middle", End("tail")))
  // Unreachable temporary allocations are reclaimed by the BEAM per-process tracing GC.
  let _ = list.range(1, 10_000)
  let _ = run_garbage_collect()
  let assert Link(_, Link(_, End(tail_value))) = head
  tail_value
}
