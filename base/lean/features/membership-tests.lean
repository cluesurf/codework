def allowedRoles : List String :=
  ["admin", "editor", "viewer"]

def isAllowedRole (role : String) : Bool :=
  decide (role ∈ allowedRoles)

theorem roleChecks :
    isAllowedRole "editor" = true ∧ isAllowedRole "guest" = false :=
  ⟨rfl, rfl⟩
