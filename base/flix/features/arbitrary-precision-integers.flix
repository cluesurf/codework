def bigPow(base: BigInt, exp: Int32): BigInt =
    def loop(e: Int32, acc: BigInt): BigInt =
        if (e <= 0) acc else loop(e - 1, acc * base);
    loop(exp, 1ii)

def factorial(n: BigInt): BigInt =
    def loop(k: BigInt, acc: BigInt): BigInt =
        if (k <= 1ii) acc else loop(k - 1ii, acc * k);
    loop(n, 1ii)

def main(): Unit \ IO =
    println(bigPow(2ii, 100));
    println(factorial(30ii))
