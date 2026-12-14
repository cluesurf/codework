# math_internal.py defines clamp(value, lower, upper) -> max(lower, min(value, upper))
# prelude.py reexports clamp via PEP 484 explicit alias and __all__:
from math_internal import clamp as clamp

__all__ = ["clamp"]


def main() -> None:
    # Callers import `from prelude import clamp` without touching math_internal.
    print(clamp(15, 0, 10))
    print(clamp(-2, 0, 10))
