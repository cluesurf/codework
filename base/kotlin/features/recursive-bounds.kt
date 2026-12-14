data class Version(val major: Int, val minor: Int) : Comparable<Version> {
    override fun compareTo(other: Version): Int =
        compareValuesBy(this, other, Version::major, Version::minor)
}

fun <T : Comparable<T>> maximum(first: T, second: T): T =
    if (first.compareTo(second) >= 0) first else second

fun main() {
    println(maximum(Version(1, 9), Version(2, 1)))
    println(maximum(Version(3, 0), Version(3, 0)))
}
