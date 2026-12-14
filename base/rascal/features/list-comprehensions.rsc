module Comprehensions

list[int] evenSquares() {
    return [x * x | int x <- [1..11], x % 2 == 0];
}
