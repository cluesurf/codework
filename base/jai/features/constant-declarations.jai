#import "Basic";

MAX_RETRIES :: 3;

total_attempts :: (extra: int) -> int {
    return MAX_RETRIES + extra;
}

main :: () {
    print("%\n", total_attempts(2));
}
