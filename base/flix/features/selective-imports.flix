mod Stats {
    pub def min(a: Int32, b: Int32): Int32 = if (a < b) a else b
    pub def max(a: Int32, b: Int32): Int32 = if (a > b) a else b
    pub def abs(a: Int32): Int32 = if (a < 0) -a else a
}

use Stats.{min, max}

def main(): Unit \ IO =
    println(min(3, 7));
    println(max(3, 7))
    // Referencing `abs(-3)` is an unresolved-name compile error since `abs` was not imported.
