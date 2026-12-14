def double(n: int) -> int:
    """Return twice the given integer.

    Parameters
    ----------
    n : int
        The integer value to double.

    Returns
    -------
    int
        The doubled value `n * 2`.
    """
    return n * 2


print(double(6))
print((double.__doc__ or "").splitlines()[0])
