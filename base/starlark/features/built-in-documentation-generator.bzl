# Generate API Markdown/HTML docs from docstrings with Bazel Stardoc: bazel build //:docs
def add_tax(price, rate):
    """Computes a price inclusive of tax.

    Args:
        price: Base monetary amount.
        rate: Fractional tax rate such as 0.08.

    Returns:
        The taxed total price * (1.0 + rate).
    """
    return price * (1.0 + rate)

print(add_tax(100.0, 0.08))  # 108.0
