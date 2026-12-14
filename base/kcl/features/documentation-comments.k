"""Double an integer value for documentation extraction via `kcl doc`."""

schema Doubler:
    """Computes twice a signed integer input.

    Attributes
    ----------
    value : int
        Input number to double.
    doubled : int
        Result equal to `2 * value`.
    """
    value: int
    doubled: int = value * 2

double = lambda n: int -> int {
    Doubler { value = n }.doubled
}

assert double(6) == 12
