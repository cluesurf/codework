#import "Basic";

// Returns twice the given integer value.
double_value :: (n: int) -> int {
    return 2 * n; // multiply input by 2
}

main :: () {
    print("% %\n", double_value(6), double_value(-3));
}
