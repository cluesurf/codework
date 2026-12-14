val defaultHealthcheck: Map<String, Any> = mapOf(
    "path" to "/healthz",
    "intervalSeconds" to 10,
    "timeoutSeconds" to 2,
    "retries" to 3
)

val serviceDefaults: Map<String, Any> = mapOf(
    "name" to "web-api",
    "environment" to "dev",
    "port" to 8080,
    "replicas" to 1,
    "memoryLimitMb" to 512,
    "healthcheck" to defaultHealthcheck
)

val environmentPresets: Map<String, Map<String, Any>> = mapOf(
    "dev" to mapOf(
        "environment" to "dev",
        "replicas" to 1,
        "memoryLimitMb" to 512,
        "healthcheck" to mapOf("intervalSeconds" to 15)
    ),
    "prod" to mapOf(
        "environment" to "prod",
        "replicas" to 3,
        "memoryLimitMb" to 2048,
        "healthcheck" to mapOf("intervalSeconds" to 5, "retries" to 5)
    )
)

@Suppress("UNCHECKED_CAST")
val renderService: (String, Map<String, Any>) -> Map<String, Any> = { environment, overrides ->
    val preset = environmentPresets[environment]
        ?: throw GradleException("unknown environment: $environment")
    val merged = LinkedHashMap<String, Any>(serviceDefaults)
    merged.putAll(preset)
    merged.putAll(overrides)

    val mergedHealth = LinkedHashMap<String, Any>(defaultHealthcheck)
    val presetHealth = preset["healthcheck"] as? Map<String, Any>
    if (presetHealth != null) {
        mergedHealth.putAll(presetHealth)
    }
    val overrideHealth = overrides["healthcheck"] as? Map<String, Any>
    if (overrideHealth != null) {
        mergedHealth.putAll(overrideHealth)
    }
    merged["healthcheck"] = mergedHealth
    merged
}

extra["renderService"] = renderService
extra["devManifest"] = renderService("dev", emptyMap())
extra["prodManifest"] = renderService("prod", emptyMap())
