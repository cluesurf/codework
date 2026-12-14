def sumTo(n: Int64, acc: Int64): Int64 =
    if (n <= 0i64) acc
    else sumTo(n - 1i64, acc + n)

def main(): Unit \ IO =
    println(sumTo(100_000i64, 0i64))
