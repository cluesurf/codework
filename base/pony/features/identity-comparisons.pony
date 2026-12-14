class Node is Equatable[Node]
  let value: I64

  new create(value': I64) =>
    value = value'

  fun box eq(that: box->Node): Bool =>
    value == that.value

actor Main
  new create(env: Env) =>
    let first = Node(1)
    let second = Node(1)
    let same = first
    env.out.print((first == second).string()) // true (structural equality)
    env.out.print((first is same).string())   // true (same identity)
    env.out.print((first is second).string()) // false (distinct instances)
