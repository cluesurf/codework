# Generate API reference docs natively: kcl doc generate
schema TaxQuote:
    """Calculates a tax-inclusive price.

    Attributes
    ----------
    price : float
        Base item price before tax.
    rate : float
        Fractional tax rate such as 0.08.
    total : float
        Final price including tax.
    """
    price: float
    rate: float
    total: float = price * (1.0 + rate)

addTax = lambda price: float, rate: float -> float {
    TaxQuote { price = price, rate = rate }.total
}

assert abs(addTax(100.0, 0.08) - 108.0) < 1e-9
