const AllowedRoles = ["admin", "editor", "viewer"]

proc isAllowedRole(role: string): bool =
  role in AllowedRoles

echo isAllowedRole("editor")
echo isAllowedRole("guest")
