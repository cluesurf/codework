#import "Basic";

add_pair :: (left: $T, right: T) -> T {
    return left + right;
}

main :: () {
    int_sum   := add_pair(cast(s32) 4, cast(s32) 7);
    float_sum := add_pair(cast(float64) 1.5, cast(float64) 3.0);
    print("s32=% (% bytes)\n", int_sum, size_of(type_of(int_sum)));
    print("float64=% (% bytes)\n", float_sum, size_of(type_of(float_sum)));
}
