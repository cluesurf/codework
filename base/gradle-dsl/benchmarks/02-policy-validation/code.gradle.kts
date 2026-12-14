val validateService: (Map<String, Any?>) -> Map<String, Any> = { service ->
    val violations = mutableListOf<String>()

    val port = service["port"] as? Int ?: 0
    if (port < 1 || port > 65535) {
        violations.add("port_out_of_range")
    }

    val environment = service["environment"] as? String ?: "dev"
    val replicas = service["replicas"] as? Int ?: 0
    if (replicas < 1 || (environment == "prod" && replicas < 2)) {
        violations.add("prod_replicas_below_minimum")
    }

    val runAsNonRoot = service["runAsNonRoot"] as? Boolean ?: false
    val runAsUser = service["runAsUser"]
    val userValid = runAsNonRoot && when (runAsUser) {
        is Int -> runAsUser > 0
        is String -> runAsUser.trim().let { it.isNotEmpty() && it != "root" && it != "0" }
        else -> false
    }
    if (!userValid) {
        violations.add("root_user_disallowed")
    }

    val imageTag = service["imageTag"] as? String ?: ""
    if (imageTag.trim().isEmpty()) {
        violations.add("empty_image_tag")
    }

    mapOf(
        "valid" to violations.isEmpty(),
        "violations" to violations.toList()
    )
}

extra["validateService"] = validateService
