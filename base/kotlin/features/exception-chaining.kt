class ParseError(message: String) : Exception(message)
class ConfigError(message: String, cause: Throwable) : Exception(message, cause)

fun parsePort(text: String): Int =
    text.toIntOrNull() ?: throw ParseError("Invalid integer: $text")

fun loadConfigPort(text: String): Int =
    try {
        parsePort(text)
    } catch (error: ParseError) {
        throw ConfigError("Failed to load port", error)
    }

fun main() {
    println(loadConfigPort("8080"))
    try {
        loadConfigPort("abc")
    } catch (error: ConfigError) {
        println("${error.message} <- ${error.cause?.javaClass?.simpleName}")
    }
}
