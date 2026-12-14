suspend fun resolveName(name: String): String = name

suspend fun fetchGreeting(name: String): String {
    val resolved = resolveName(name)
    return "Hello, $resolved!"
}
