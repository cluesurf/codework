from std.collections import List
from std.memory import Span


fn sum_middle(items: List[Int]) -> Int:
    var middle = Span(items)[1:4]
    var total = 0
    for value in middle:
        total += value
    return total


fn main():
    var items: List[Int] = [10, 20, 30, 40, 50]
    print(sum_middle(items))
