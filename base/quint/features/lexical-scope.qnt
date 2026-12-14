module lexical_scope {
  pure val base: int = 10

  pure def addBase(x: int): int = x + base

  pure def callWithShadowedBase(): int = {
    val base = 100
    addBase(5)
  }

  run lexicalScopeTest = assert(callWithShadowedBase() == 15)
}
