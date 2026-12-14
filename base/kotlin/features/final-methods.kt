open class TokenIssuer {
    fun algorithm(): String = "SHA-256"
    open fun label(): String = "default"
}

class CustomIssuer : TokenIssuer() {
    override fun label(): String = "custom"
    // Overriding algorithm() is rejected because methods are final by default.
}

fun main() {
    val issuer = CustomIssuer()
    println("${issuer.label()}: ${issuer.algorithm()}")
}
