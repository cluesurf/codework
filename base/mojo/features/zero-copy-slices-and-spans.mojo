from std.collections import List
from std.memory import Span, UnsafePointer


fn main():
    var data: List[Int] = [10, 20, 30, 40, 50]
    var middle = Span(data)[1:4]
    var total = 0
    for value in middle:
        total += value
    var same_address = UnsafePointer(to=middle[0]) == UnsafePointer(to=data[1])
    print(total, same_address)
