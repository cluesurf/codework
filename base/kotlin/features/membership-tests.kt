fun isAllowedRole(role: String): Boolean =
    role in listOf("admin", "editor", "viewer")

fun main() {
    println(isAllowedRole("editor"))
    println(isAllowedRole("guest"))
}
