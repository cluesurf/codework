is-allowed-role = (role) ->
  role in ["admin", "editor", "viewer"]

console.log is-allowed-role("editor"), is-allowed-role("guest")
