#import "Basic";

divmod :: (dividend: int, divisor: int) -> quotient: int, remainder: int {
    return dividend / divisor, dividend % divisor;
}

main :: () {
    quotient, remainder := divmod(17, 5);
    print("(%, %)\n", quotient, remainder);
}
