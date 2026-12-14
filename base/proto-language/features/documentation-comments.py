def double(n: int) -> int:
    """Return twice the supplied integer.

    Parameters
    ----------
    n : int
        Input integer to double.

    Returns
    -------
    int
        The value 2 * n.
    """
    return 2 * n


assert double.__doc__ is not None
assert double(6) == 12
print(double(6))
