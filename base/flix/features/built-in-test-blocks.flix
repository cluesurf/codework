def add(a: Int32, b: Int32): Int32 =
    a + b

// Discovered and executed directly by `flix test` with zero external framework.
@Test
def testAddsIntegers(): Bool =
    add(2, 3) == 5
