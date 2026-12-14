sealed interface Outcome<out T, out E> {
    data class Ok<T>(val value: T) : Outcome<T, Nothing>
    data class Err<E>(val error: E) : Outcome<Nothing, E>
}

inline fun <T, U, E> Outcome<T, E>.flatMap(fn: (T) -> Outcome<U, E>): Outcome<U, E> =
    when (this) {
        is Outcome.Ok -> fn(value)
        is Outcome.Err -> this
    }

fun parsePort(raw: String): Outcome<Int, String> =
    raw.toIntOrNull()?.let { Outcome.Ok(it) } ?: Outcome.Err("invalid port")

fun checkPrivileged(port: Int): Outcome<Int, String> =
    if (port < 1024) Outcome.Err("privileged port") else Outcome.Ok(port)

fun openPort(raw: String): Outcome<Int, String> =
    parsePort(raw).flatMap(::checkPrivileged)

fun main() {
    println(openPort("8080"))
    println(openPort("80"))
}
