#import "Basic";

Int_Operation :: #type (int) -> int;

add_one :: (x: int) -> int { return x + 1; }
square  :: (x: int) -> int { return x * x; }

apply_all :: (operations: [] Int_Operation, start: int) -> int {
    value := start;
    for operation: operations {
        value = operation(value);
    }
    return value;
}

main :: () {
    operations := Int_Operation.[add_one, square];
    print("%\n", apply_all(operations, 3));
}
