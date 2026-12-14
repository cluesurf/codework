const ALLOWED_ROLES = ("admin", "editor", "viewer")

is_allowed_role(role::String)::Bool = role in ALLOWED_ROLES

println("editor -> ", is_allowed_role("editor"))
println("guest -> ", is_allowed_role("guest"))
