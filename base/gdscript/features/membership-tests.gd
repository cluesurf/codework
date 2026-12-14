extends RefCounted

const ALLOWED_ROLES: Array[String] = ["admin", "editor", "viewer"]

static func is_allowed_role(role: String) -> bool:
	return role in ALLOWED_ROLES

static func run() -> Array[bool]:
	return [is_allowed_role("editor"), is_allowed_role("guest")]
