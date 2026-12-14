pred isAllowedRole[role: String] {
  role in ("admin" + "editor" + "viewer")
}

assert roleMembership {
  isAllowedRole["admin"]
  not isAllowedRole["guest"]
}

check roleMembership for 4
