// Explicitly typed parameters and return value verified at compile time
def line_total(unit_price: int, quantity: int) -> int:
    return unit_price * quantity

let total = line_total(15, 3)
assert total == 45
print(total)
