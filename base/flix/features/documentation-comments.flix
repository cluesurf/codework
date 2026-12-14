/// Returns twice the supplied integer `n`.
///
/// Parameters:
/// - `n`: The input integer to double.
///
/// Returns `2 * n`.
pub def double(n: Int32): Int32 =
    n * 2

def main(): Unit \ IO =
    println(double(6))
