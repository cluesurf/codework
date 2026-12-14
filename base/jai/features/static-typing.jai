#import "Basic";

line_total :: (unit_price: int, quantity: int) -> int {
    return unit_price * quantity;
}

main :: () {
    total: int = line_total(15, 3);
    print("%\n", total);
}
