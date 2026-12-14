// Flix compiles to JVM bytecode; HotSpot JIT tiers up hot loops like `sumStep`
// to native machine code during warmup (inspect with `-XX:+PrintCompilation`).
def sumStep(n: Int64): Int64 =
    def loop(i: Int64, acc: Int64): Int64 =
        if (i > n) acc else loop(i + 1i64, acc + i);
    loop(1i64, 0i64)

def main(): Unit \ IO =
    println(sumStep(100_000i64))
