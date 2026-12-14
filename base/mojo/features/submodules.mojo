# Package layout:
#   math/__init__.mojo  -> defines `square`
#   math/test.mojo      -> nested test submodule run via `mojo test math/test.mojo`
from std.testing import assert_equal


fn square(value: Int) -> Int:
    return value * value


fn test_square() raises:
    assert_equal(square(5), 25)


fn main() raises:
    print(square(5))
    test_square()
