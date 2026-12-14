MACHINE RoleCheck
CONSTANTS ALLOWED_ROLES
PROPERTIES
  ALLOWED_ROLES = { "admin", "editor", "viewer" }
OPERATIONS
  ok <-- isAllowedRole(role) =
  PRE role : STRING
  THEN
    ok := bool(role : ALLOWED_ROLES)
  END
END
