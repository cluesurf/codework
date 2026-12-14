# Verified statically by type checkers such as mypy or pyright.
def line_total(unit_price: int, quantity: int) -> int:
    return unit_price * quantity


print(line_total(15, 3))
