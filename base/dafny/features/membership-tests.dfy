predicate IsAllowedRole(role: string)
{
  role in ["admin", "editor", "viewer"]
}

method Main() {
  assert IsAllowedRole("editor");
  assert !IsAllowedRole("guest");
  print IsAllowedRole("editor"), ", ", IsAllowedRole("guest"), "\n";
}
