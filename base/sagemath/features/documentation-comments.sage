def double(number):
    r"""
    Return twice the given number.

    INPUT:

    - ``number`` -- numeric value to double

    OUTPUT:

    The product ``2 * number``.
    """
    return 2 * number


assert double(6) == 12
assert "twice the given number" in double.__doc__
print(double(6))
