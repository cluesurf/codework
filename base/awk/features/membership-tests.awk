function isAllowedRole(role,    allowed) {
  allowed["admin"] = 1
  allowed["editor"] = 1
  allowed["viewer"] = 1
  return role in allowed
}

BEGIN {
  print isAllowedRole("editor") ? "true" : "false"
  print isAllowedRole("guest") ? "true" : "false"
}
