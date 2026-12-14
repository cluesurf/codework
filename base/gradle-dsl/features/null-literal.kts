val nickname: String? = null

fun displayName(name: String?): String = name ?: "guest"

println(displayName(nickname))
println(displayName("Ada"))
