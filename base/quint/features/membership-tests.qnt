module membership_tests {
  pure val allowedRoles: Set[str] = Set("admin", "editor", "viewer")

  pure def isAllowedRole(role: str): bool =
    role.in(allowedRoles)

  run membershipTest = {
    assert(isAllowedRole("editor") and not(isAllowedRole("guest")))
  }
}
