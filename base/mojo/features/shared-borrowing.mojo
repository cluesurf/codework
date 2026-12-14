from std.memory import Pointer


fn sum_shared(read first: Int, read second: Int) -> Int:
    return first + second


fn main():
    var score = 10
    var ref_a = Pointer(to=score)
    var ref_b = Pointer(to=score)
    print(ref_a[] + ref_b[])
    print(sum_shared(score, score))
    # Mutating `score = 20` while `ref_a` is live fails compile-time origin checking.
