MODULE MembershipTests;

TYPE
  Role = {Admin, Editor, Viewer, Guest};
  RoleSet = SET OF Role;

CONST
  AllowedRoles = RoleSet {Role.Admin, Role.Editor, Role.Viewer};

PROCEDURE IsAllowedRole (role: Role): BOOLEAN =
BEGIN
  RETURN role IN AllowedRoles;
END IsAllowedRole;

BEGIN
  <* ASSERT IsAllowedRole (Role.Editor) *>
  <* ASSERT NOT IsAllowedRole (Role.Guest) *>
END MembershipTests.
