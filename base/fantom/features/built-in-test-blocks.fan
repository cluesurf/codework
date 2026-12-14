// Discover and run with Fantom's built-in test runner: fant built-in-test-blocks.fan
class MathTest : Test {
  static Int add(Int a, Int b) {
    return a + b
  }

  Void testAddsIntegers() {
    verifyEq(add(2, 3), 5)
  }
}
