apply(from = "code.gradle.kts")

tasks.register("verify") {
    doLast {
        @Suppress("UNCHECKED_CAST")
        val validateService = extra["validateService"] as (Map<String, Any?>) -> Map<String, Any>

        val validDev = mapOf<String, Any?>(
            "environment" to "dev",
            "port" to 8080,
            "replicas" to 1,
            "runAsNonRoot" to true,
            "runAsUser" to 10001,
            "imageTag" to "v1.4.2"
        )
        val validProd = validDev + mapOf("environment" to "prod", "replicas" to 3)

        fun assertCase(label: String, input: Map<String, Any?>, expectValid: Boolean, expectViolations: List<String>) {
            val result = validateService(input)
            require(result["valid"] == expectValid) { "$label: expected valid=$expectValid, got $result" }
            require(result["violations"] == expectViolations) { "$label: expected violations=$expectViolations, got $result" }
        }

        assertCase("validDev", validDev, true, emptyList())
        assertCase("validProd", validProd, true, emptyList())
        assertCase("portZero", validProd + ("port" to 0), false, listOf("port_out_of_range"))
        assertCase("portHigh", validProd + ("port" to 70000), false, listOf("port_out_of_range"))
        assertCase("prodReplicas", validProd + ("replicas" to 1), false, listOf("prod_replicas_below_minimum"))
        assertCase("rootUid", validProd + ("runAsUser" to 0), false, listOf("root_user_disallowed"))
        assertCase("rootFlag", validProd + ("runAsNonRoot" to false), false, listOf("root_user_disallowed"))
        assertCase("emptyTag", validProd + ("imageTag" to ""), false, listOf("empty_image_tag"))

        println("pass")
    }
}
