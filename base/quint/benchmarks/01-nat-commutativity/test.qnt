module test {
  import code.* from "./code"

  pure val domain = 0.to(8)

  val allIdentityHold: bool =
    domain.forall(a => rightIdentity(a))

  val allCommutativeHold: bool =
    domain.forall(a => domain.forall(b => commutative(a, b)))

  run natCommutativityTest = {
    assert(allIdentityHold and allCommutativeHold)
  }
}
