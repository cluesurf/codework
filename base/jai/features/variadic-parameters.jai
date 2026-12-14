#import "Basic";

sum_all :: (values: ..int) -> int {
    total := 0;
    for values {
        total += it;
    }
    return total;
}

main :: () {
    print("% %\n", sum_all(1, 2, 3, 4), sum_all());
}
