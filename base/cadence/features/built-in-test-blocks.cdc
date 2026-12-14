import Test

access(all) fun add(_ a: Int, _ b: Int): Int {
    return a + b
}

// Discovered and executed directly by `flow test` without external frameworks.
access(all) fun testAddsIntegers() {
    Test.assertEqual(5, add(2, 3))
}
