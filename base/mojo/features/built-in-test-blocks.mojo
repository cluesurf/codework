# Discovered and run natively with: mojo test
from std.testing import assert_equal


fn add(a: Int, b: Int) -> Int:
    return a + b


fn test_adds_integers() raises:
    assert_equal(add(2, 3), 5)
