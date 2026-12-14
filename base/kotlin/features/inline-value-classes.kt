@JvmInline
value class UserId(val raw: Int)

fun isAdmin(id: UserId): Boolean = id.raw == 1

fun main() {
    println(isAdmin(UserId(1)))
    // Compile-time type mismatch: isAdmin(1)
}
