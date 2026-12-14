// Discovered and executed directly by: codeql test run
bindingset[a, b]
int add(int a, int b) {
  result = a + b
}

query predicate testAdd(int actual, int expected) {
  actual = add(2, 3) and
  expected = 5 and
  actual = expected
}
