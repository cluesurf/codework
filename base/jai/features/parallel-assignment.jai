#import "Basic";

swap :: (first: int, second: int) -> int, int {
    a := first;
    b := second;
    a, b = b, a;
    return a, b;
}

main :: () {
    a, b := swap(1, 2);
    print("(%, %)\n", a, b);
}
