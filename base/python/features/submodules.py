# Package layout:
#   math_package/__init__.py defines square(value) -> value * value
#   math_package/test.py is a nested submodule run via `python3 -m math_package.test`
from . import square


def run_tests() -> None:
    assert square(5) == 25
    assert square(-3) == 9


if __name__ == "__main__":
    run_tests()
