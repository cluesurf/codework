apply(from = "code.gradle.kts")

tasks.register("verify") {
    doLast {
        @Suppress("UNCHECKED_CAST")
        val renderService = extra["renderService"] as (String, Map<String, Any>) -> Map<String, Any>
        @Suppress("UNCHECKED_CAST")
        val dev = extra["devManifest"] as Map<String, Any>
        @Suppress("UNCHECKED_CAST")
        val prod = extra["prodManifest"] as Map<String, Any>

        val customProd = renderService(
            "prod",
            mapOf(
                "replicas" to 5,
                "port" to 9090,
                "memoryLimitMb" to 4096,
                "healthcheck" to mapOf("path" to "/readyz")
            )
        )

        @Suppress("UNCHECKED_CAST")
        val devHealth = dev["healthcheck"] as Map<String, Any>
        @Suppress("UNCHECKED_CAST")
        val prodHealth = prod["healthcheck"] as Map<String, Any>
        @Suppress("UNCHECKED_CAST")
        val customHealth = customProd["healthcheck"] as Map<String, Any>

        require(dev["name"] == "web-api")
        require(dev["environment"] == "dev")
        require(dev["replicas"] == 1)
        require(dev["port"] == 8080)
        require(dev["memoryLimitMb"] == 512)
        require(devHealth["path"] == "/healthz")
        require(devHealth["intervalSeconds"] == 15)
        require(devHealth["timeoutSeconds"] == 2)

        require(prod["environment"] == "prod")
        require(prod["replicas"] == 3)
        require(prod["memoryLimitMb"] == 2048)
        require(prodHealth["intervalSeconds"] == 5)
        require(prodHealth["retries"] == 5)

        require(customProd["replicas"] == 5)
        require(customProd["port"] == 9090)
        require(customProd["memoryLimitMb"] == 4096)
        require(customHealth["path"] == "/readyz")
        require(customHealth["intervalSeconds"] == 5)

        println("pass")
    }
}
