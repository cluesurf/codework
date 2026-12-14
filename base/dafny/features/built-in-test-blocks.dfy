// Run directly with the built-in test runner: `dafny test built-in-test-blocks.dfy`
function Add(a: int, b: int): int
{
  a + b
}

method {:test} TestAddsIntegers() {
  expect Add(2, 3) == 5, "expected Add(2, 3) == 5";
}
