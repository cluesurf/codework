module let_polymorphism {
  pure def pairIdentity(): (int, str) = {
    def id(x) = x
    (id(42), id("ok"))
  }

  run letPolymorphismTest = assert(pairIdentity() == (42, "ok"))
}
