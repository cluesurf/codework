fn line_total(unit_price: Int, quantity: Int) -> Int:
    return unit_price * quantity


fn main():
    print(line_total(15, 3))
    # line_total("15", 3) is rejected at compile time by Mojo's static type checker.
