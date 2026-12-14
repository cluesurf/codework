module demo.TracingCollection

struct Node = { label, next }

function main = |args| {
  let head = Node("head", Node("middle", Node("tail", null)))
  if true {
    let orphanA = Node("a", null)
    let orphanB = Node("b", orphanA)
    orphanA: next(orphanB)
  }
  java.lang.System.gc()
  println(head: next(): next(): label())
}
