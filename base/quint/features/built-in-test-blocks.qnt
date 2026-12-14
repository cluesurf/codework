module built_in_test_blocks {
  pure def add(a: int, b: int): int = a + b

  // Discovered and executed directly via: quint test built-in-test-blocks.qnt
  run addsIntegersTest = assert(add(2, 3) == 5)
}
