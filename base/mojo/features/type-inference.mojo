from std.collections import List


fn doubled_sum() -> Int:
    var items: List[Int] = [1, 2, 3]
    var total = 0
    for item in items:
        var doubled = item * 2
        total += doubled
    return total


fn main():
    print(doubled_sum())
