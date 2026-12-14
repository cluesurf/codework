#import "Basic";

positive_ratio :: (numerator: int, denominator: int) -> int {
    assert(denominator > 0, "denominator must be positive");
    return numerator / denominator;
}

main :: () {
    print("%\n", positive_ratio(10, 2));
}
