allowed:("admin";"editor";"viewer")
isAllowedRole:{[role] (allowed?role)<#allowed}

isAllowedRole "editor"   / 1
isAllowedRole "guest"    / 0
