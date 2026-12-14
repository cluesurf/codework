fun displayName(nickname: String?): String =
    if (nickname == null) "guest" else nickname

fun main() {
    val nickname: String? = null
    println(displayName(nickname))
    println(displayName("Ada"))
    println(displayName(""))
}
