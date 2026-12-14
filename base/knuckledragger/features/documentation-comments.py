def double(n: int) -> int:
    """Double an integer value.

    Args:
        n: The integer to double.

    Returns:
        The value 2 * n.
    """
    return n * 2


assert double(6) == 12
assert double.__doc__ is not None
