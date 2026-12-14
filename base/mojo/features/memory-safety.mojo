from std.collections import List
from std.memory import Span


fn sum_slice(values: Span[Int]) -> Int:
    var total = 0
    for value in values:
        total += value
    return total


fn main():
    var numbers: List[Int] = [2, 4, 6]
    var total = sum_slice(Span(numbers))
    numbers.append(8)
    print(total, len(numbers))
