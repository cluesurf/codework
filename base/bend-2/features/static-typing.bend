def line_total(unit_price: U64, quantity: U64) -> U64:
  unit_price * quantity

def main() -> U64:
  line_total(15, 3)
