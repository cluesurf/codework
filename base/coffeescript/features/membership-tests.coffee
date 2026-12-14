isAllowedRole = (role) ->
  role in ["admin", "editor", "viewer"]

console.log isAllowedRole("editor"), isAllowedRole("guest")
