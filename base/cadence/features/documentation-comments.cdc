/// Doubles an integer value.
///
/// @param n The integer input to double.
/// @return Twice the input value.
access(all) fun double(_ n: Int): Int {
    return n * 2
}

access(all) fun main(): Int {
    return double(6)
}
