from std.collections import List


struct OddSquareIter(Copyable, Movable):
    var data: List[Int]
    var index: Int

    fn __init__(out self, data: List[Int]):
        self.data = data.copy()
        self.index = 0

    fn __has_next__(mut self) -> Bool:
        while self.index < len(self.data) and self.data[self.index] % 2 == 0:
            self.index += 1
        return self.index < len(self.data)

    fn __next__(mut self) -> Int:
        var value = self.data[self.index]
        self.index += 1
        return value * value


fn odd_square_sum(items: List[Int]) -> Int:
    var iterator = OddSquareIter(items)
    var total = 0
    while iterator.__has_next__():
        total += iterator.__next__()
    return total


fn main():
    print(odd_square_sum([1, 2, 3, 4, 5]))
