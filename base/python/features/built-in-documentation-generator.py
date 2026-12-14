# Generate browsable HTML docs: python3 -m pydoc -w pricing
import pydoc


def add_tax(price: float, rate: float) -> float:
    """Return the price after applying a fractional tax rate.

    Parameters
    ----------
    price : float
        Base price before tax.
    rate : float
        Tax rate as a fraction such as 0.08 for 8%.

    Returns
    -------
    float
        Total price including tax.
    """
    return round(price * (1.0 + rate), 2)


html_reference = pydoc.HTMLDoc().docroutine(add_tax)
print(add_tax(100.0, 0.08))
print("add_tax" in html_reference)
