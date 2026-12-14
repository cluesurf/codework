# Build browsable HTML reference docs: sage --docbuild reference html
from sage.misc.sagedoc import format as format_doc
from sage.misc.sageinspect import sage_getdoc


def add_tax(price, rate):
    r"""
    Return the total price after applying a fractional tax rate.

    INPUT:

    - ``price`` -- base price before tax
    - ``rate`` -- tax rate as a fraction such as ``0.08`` for 8%

    OUTPUT:

    The total price rounded to two decimal places.
    """
    return round(price * (1 + rate), 2)


rendered_doc = format_doc(sage_getdoc(add_tax))
assert add_tax(100.0, 0.08) == 108.0
assert "tax rate" in rendered_doc
print(add_tax(100.0, 0.08))
