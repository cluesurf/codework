apply(from = "code.gradle.kts")

tasks.register("verify") {
    dependsOn("package")
    doLast {
        @Suppress("UNCHECKED_CAST")
        val executedStages = extra["executedStages"] as List<String>
        @Suppress("UNCHECKED_CAST")
        val dagMetadata = extra["dagMetadata"] as Map<String, Map<String, Any>>

        require(executedStages == listOf("compile", "test", "package")) {
            "expected [compile, test, package], got $executedStages"
        }
        require(dagMetadata["compile"]?.get("dependsOn") == emptyList<String>())
        require(dagMetadata["compile"]?.get("outputs") == listOf("build/app.bin"))
        require(dagMetadata["test"]?.get("dependsOn") == listOf("compile"))
        require(dagMetadata["test"]?.get("outputs") == listOf("build/test-report.json"))
        require(dagMetadata["package"]?.get("dependsOn") == listOf("compile", "test"))
        require(dagMetadata["package"]?.get("outputs") == listOf("dist/service-1.0.0.tar.gz"))

        println("pass")
    }
}
