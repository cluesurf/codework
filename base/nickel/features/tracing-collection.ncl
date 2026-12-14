# Unreachable records and local cycles are reclaimed automatically by the runtime.
let build_chain =
  let orphan_cycle = {
    left = { value = "a", peer = right },
    right = { value = "b", peer = left },
  }
  in
  let tail = { value = "tail", next = null } in
  let middle = { value = "middle", next = tail } in
  let head = { value = "head", next = middle } in
  head
in
{
  tail_value = build_chain.next.next.value,
}
