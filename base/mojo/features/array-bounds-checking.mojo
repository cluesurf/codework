from std.collections import List


fn read_at(numbers: List[Int], index: Int) raises -> Int:
    if index < 0 or index >= len(numbers):
        raise Error(t"index {index} out of bounds for length {len(numbers)}")
    return numbers[index]


fn main():
    var numbers: List[Int] = [10, 20, 30]
    try:
        print(read_at(numbers, 2))
        print(read_at(numbers, 5))
    except error:
        print(error)
