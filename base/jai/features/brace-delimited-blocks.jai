#import "Basic";

clamp :: (value: int, low: int, high: int) -> int {
    if value < low {
        return low;
    }
    if value > high {
        return high;
    }
    return value;
}

main :: () {
    print("% % %\n", clamp(15, 0, 10), clamp(-3, 0, 10), clamp(7, 0, 10));
}
