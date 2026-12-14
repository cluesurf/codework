# Run embedded SageMath doctests: sage -t documentation-tests.sage
def double(number):
    r"""
    Return twice the integer ``number``.

    EXAMPLES::

        sage: double(4)
        8
        sage: double(4) == 8
        True
    """
    return 2 * number


assert double(4) == 8
print(double(4))
