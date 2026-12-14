# cython: language_level=3
# cython: embedsignature=True

cpdef int double(int value):
    """Double an integer value.

    Parameters
    ----------
    value : int
        Input integer to multiply by two.

    Returns
    -------
    int
        Twice the supplied integer.
    """
    return value * 2


print(double(6))
