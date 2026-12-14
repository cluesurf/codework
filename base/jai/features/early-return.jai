#import "Basic";

first_even :: (numbers: [] int) -> int {
    for numbers {
        if it % 2 == 0 return it;
    }
    return -1;
}

main :: () {
    print("% %\n", first_even(int.[1, 3, 8, 10]), first_even(int.[1, 3, 5]));
}
