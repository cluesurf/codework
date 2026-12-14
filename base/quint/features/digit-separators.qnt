module digit_separators {
  pure val oneMillion: int = 1_000_000
  pure val equalsPlain: bool = oneMillion == 1000000

  run digitSeparatorTest = assert(equalsPlain)
}
