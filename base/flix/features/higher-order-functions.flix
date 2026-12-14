def applyTwice(fn: Int32 -> Int32, value: Int32): Int32 =
    fn(fn(value))

def main(): Unit \ IO =
    println(applyTwice(x -> x + 3, 4));
    println(applyTwice(x -> x * 2, 3))
