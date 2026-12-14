#import "Basic";

halvings :: (n: int) -> int {
    value := n;
    steps := 0;
    while value > 1 {
        value /= 2;
        steps += 1;
    }
    return steps;
}

main :: () {
    print("% %\n", halvings(16), halvings(1));
}
