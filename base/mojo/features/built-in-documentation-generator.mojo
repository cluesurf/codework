# Generate API documentation: mojo doc . -o docs.json
fn add_tax(price: Float64, rate: Float64) -> Float64:
    """Compute a price including tax.

    Args:
        price: The base amount before tax.
        rate: The fractional tax rate.

    Returns:
        The total price including tax.
    """
    return price * (1.0 + rate)


fn main():
    print(add_tax(100.0, 0.08))
