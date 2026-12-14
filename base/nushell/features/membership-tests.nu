def is-allowed-role [role: string]: nothing -> bool {
  let allowed = ["admin", "editor", "viewer"]
  $role in $allowed
}

print (is-allowed-role "editor")
print (is-allowed-role "guest")
