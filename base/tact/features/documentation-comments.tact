/// Doubles the supplied integer.
/// @param n input integer
/// @return 2 * n
fun double(n: Int): Int {
    return n * 2;
}

fun checkDouble(): Int {
    return double(6);
}
