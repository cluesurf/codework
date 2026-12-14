type role = #member | #admin
type profile = {name: [3]u8, role: role, active: bool}

def role_label (r: role) : []u8 =
  match r
  case #member -> "member"
  case #admin -> "admin"

entry main : ([3]u8, []u8, bool, []u8) =
  let original : profile = {name = "Ada", role = #member, active = true}
  let promoted : profile = original with role = #admin
  in (promoted.name, role_label promoted.role, promoted.active, role_label original.role)
