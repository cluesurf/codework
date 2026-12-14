from std.collections import List


fn first_even(numbers: List[Int]) -> Int:
    for number in numbers:
        if number % 2 == 0:
            return number
    return -1


fn main():
    print(first_even([1, 3, 8, 10]))
    print(first_even([1, 3, 5]))
