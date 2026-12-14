func readAt(numbers : [Int], index : Nat) : Int {
  numbers[index]
};

let numbers : [Int] = [10, 20, 30];
assert (readAt(numbers, 2) == 30);
// readAt(numbers, 5) traps at runtime with an array index out-of-bounds error.
