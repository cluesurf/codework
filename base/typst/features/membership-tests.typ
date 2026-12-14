#let is-allowed-role(role) = {
  role in ("admin", "editor", "viewer")
}

#assert.eq(is-allowed-role("editor"), true)
#assert.eq(is-allowed-role("guest"), false)
