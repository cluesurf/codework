module test {
  import code.* from "./code"

  pure val samples: List[List[int]] = List(
    List(),
    List(2),
    List(1, 3, 5),
    List(1, 2, 2, 4)
  )

  pure val keys: Set[int] = Set(0, 1, 2, 3, 5, 6)

  val sortedInsertInvariant: bool =
    samples.indices().forall(i => {
      val seq = samples[i]
      keys.forall(k => {
        val out = sortedInsert(seq, k)
        isSorted(seq) and isSorted(out) and preservesMembership(seq, k, out)
      })
    })

  run sortedInsertTest = {
    assert(sortedInsertInvariant)
  }
}
