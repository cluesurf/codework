#import "Basic";

read_at :: (numbers: [] int, index: int) -> int {
    return numbers[index];
}

main :: () {
    numbers := int.[10, 20, 30];
    print("valid=%\n", read_at(numbers, 2));
    // read_at(numbers, 5) aborts with a runtime array bounds check failure.
}
