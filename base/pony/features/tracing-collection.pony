class ChainNode
  let value: String
  var next: (ChainNode | None)

  new create(value': String, next': (ChainNode | None) = None) =>
    value = value'
    next = next'

primitive GraphBuilder
  fun create_orphan_cycle() =>
    let orphan_a = ChainNode("orphanA")
    let orphan_b = ChainNode("orphanB", orphan_a)
    orphan_a.next = orphan_b
    // Both nodes become unreachable when this frame exits and are reclaimed by tracing GC.

actor Main
  new create(env: Env) =>
    let tail = ChainNode("tail")
    let middle = ChainNode("middle", tail)
    let head = ChainNode("head", middle)
    GraphBuilder.create_orphan_cycle()
    match head.next
    | let m: ChainNode =>
      match m.next
      | let t: ChainNode => env.out.print(t.value) // tail
      end
    end
