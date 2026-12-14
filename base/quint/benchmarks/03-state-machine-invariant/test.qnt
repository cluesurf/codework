module test {
  import code.* from "./code"

  val safetyInvariant: bool =
    typeOK and mutualExclusion

  run mutexInterleavingTest = {
    init
      .expect(safetyInvariant)
      .then(request1)
      .expect(safetyInvariant)
      .then(request2)
      .expect(safetyInvariant)
      .then(enter1)
      .expect(safetyInvariant)
      .then(exit1)
      .expect(safetyInvariant)
      .then(enter2)
      .expect(safetyInvariant)
      .then(exit2)
      .expect(safetyInvariant)
  }
}
