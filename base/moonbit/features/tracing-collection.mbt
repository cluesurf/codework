struct Node {
  value : String
  mut next : Node?
}

fn spawn_orphan_cycle() -> Unit {
  let orphan_a : Node = { value: "a", next: None }
  let orphan_b : Node = { value: "b", next: Some(orphan_a) }
  orphan_a.next = Some(orphan_b)
  // Both nodes become unreachable on return and are reclaimed by tracing GC.
}

fn main {
  let tail : Node = { value: "tail", next: None }
  let middle : Node = { value: "middle", next: Some(tail) }
  let head : Node = { value: "head", next: Some(middle) }
  spawn_orphan_cycle()
  match head.next {
    Some(m) =>
      match m.next {
        Some(t) => println(t.value)
        None => ()
      }
    None => ()
  }
}
