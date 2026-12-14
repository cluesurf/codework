# Run embedded docstring examples: python3 -m doctest -v double.py
import doctest


def double(n: int) -> int:
    """Return twice the integer n.

    >>> double(4)
    8
    """
    return n * 2


if __name__ == "__main__":
    print(doctest.testmod())
