let makeNode = fun(name: Str, next: Any) -> { name!: Str, next: Any } do
  return({ name: name, next: next })
end

let tail = makeNode("tail", null)
let middle = makeNode("middle", tail)
let head = makeNode("head", middle)

let createOrphanCycle = fun() -> Null do
  let orphanA = makeNode("orphanA", null)
  let orphanB = makeNode("orphanB", orphanA)
  orphanA.next = orphanB
  return(null)
end

createOrphanCycle()
print([head.name, head.next.name, head.next.next.name])
