val allowedRoles = listOf("admin", "editor", "viewer")

fun isAllowedRole(role: String): Boolean = role in allowedRoles

println(isAllowedRole("editor"))
println(isAllowedRole("guest"))
