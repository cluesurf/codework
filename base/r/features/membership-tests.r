is_allowed_role <- function(role) {
  allowed <- c("admin", "editor", "viewer")
  role %in% allowed
}

print(is_allowed_role("editor"))
print(is_allowed_role("guest"))
