#import "Basic";

summarize :: () -> int {
    count := 42;
    scores := float64.[1.5, 2.5];
    return count + scores.count;
}

main :: () {
    print("%\n", summarize());
}
