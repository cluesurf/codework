from std.algorithm import parallelize
from std.collections import List


fn parallel_square(xs: List[Int]) -> List[Int]:
    var count = len(xs)
    var ys = List[Int](length=count, fill=0)

    @parameter
    fn worker(index: Int):
        ys[index] = xs[index] * xs[index]

    parallelize[worker](count)
    return ys^


fn main():
    var squared = parallel_square([1, 2, 3, 4, 5, 6])
    for value in squared:
        print(value)
