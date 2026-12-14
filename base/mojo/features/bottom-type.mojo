from std.os import abort


fn fail[T: AnyType](message: String) -> T:
    return abort[T](message)


fn require_positive(n: Int) -> Int:
    if n > 0:
        return n
    return fail[Int]("expected positive integer")


fn main():
    print(require_positive(8))
