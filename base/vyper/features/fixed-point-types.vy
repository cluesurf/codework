# pragma version ^0.4.0

@external
@pure
def money_totals() -> (decimal, decimal):
    subtotal: decimal = 12.50 + 3.75
    doubled: decimal = 10.00 * 2.0
    return subtotal, doubled
