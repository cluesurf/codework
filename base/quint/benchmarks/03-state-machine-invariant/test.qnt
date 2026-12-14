module test {
  import code.* from "./code"

  val safetyInvariant: bool =
    typeOK and mutualExclusion

  run mutexInterleavingTest = {
    init
      .then(assert(safetyInvariant))
      .then(request1)
      .then(assert(safetyInvariant))
      .then(request2)
      .then(assert(safetyInvariant))
      .then(enter2)
      .then(assert(safetyInvariant))
      .then(exit2)
      .then(assert(safetyInvariant))
      .then(enter1)
      .then(assert(safetyInvariant))
      .then(exit1)
      .then(assert(safetyInvariant))
  }
}
