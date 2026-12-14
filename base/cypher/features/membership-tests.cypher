WITH ["admin", "editor", "viewer"] AS allowedRoles
UNWIND ["editor", "guest"] AS role
RETURN role, (role IN allowedRoles) AS isAllowedRole;
