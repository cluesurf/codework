def addOne(n: Int32): Int32 = n + 1

def square(n: Int32): Int32 = n * n

def applyAll(steps: List[Int32 -> Int32], initial: Int32): Int32 =
    List.foldLeft((acc, fn) -> fn(acc), initial, steps)

def main(): Unit \ IO =
    let pipeline = List#{addOne, square};
    println(applyAll(pipeline, 3))
