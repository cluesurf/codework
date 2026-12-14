module test {
  import code.* from "./code"

  pure val samples: List[List[int]] = List(
    List(),
    List(2),
    List(1, 3, 5),
    List(1, 2, 2, 4)
  )

  pure val probeKeys: Set[int] = Set(0, 1, 2, 3, 5, 6)

  val sortedInsertInvariant: bool =
    samples.indices().forall(i => {
      val current = samples[i]
      probeKeys.forall(k => {
        val inserted = sortedInsert(current, k)
        isSorted(current) and isSorted(inserted) and preservesMembership(current, k, inserted)
      })
    })

  run sortedInsertTest = {
    assert(sortedInsertInvariant)
  }
}
