// Gleam runs on BEAM and invokes sibling Erlang modules directly on the shared VM.
pub type ErlangQueue(a)

@external(erlang, "queue", "new")
fn queue_new() -> ErlangQueue(a)

@external(erlang, "queue", "in")
fn queue_push(item: a, queue: ErlangQueue(a)) -> ErlangQueue(a)

@external(erlang, "queue", "len")
fn queue_length(queue: ErlangQueue(a)) -> Int

pub fn erlang_queue_size() -> Int {
  queue_new()
  |> queue_push("alpha", _)
  |> queue_push("beta", _)
  |> queue_length
}
