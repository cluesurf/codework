val ports = mapOf(
    "http" to 80,
    "https" to 443,
    "ssh" to 22,
)

fun lookupPort(protocol: String): Int? = ports[protocol]

println(lookupPort("https"))
println(lookupPort("ssh"))
