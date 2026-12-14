#import "Basic";

add_ten_locally :: (amount: int) -> int {
    amount = amount + 10;
    return amount;
}

main :: () {
    price := 50;
    returned := add_ten_locally(price);
    print("returned=% caller_price=%\n", returned, price);
}
