datatype Profile = Profile(name: string, role: string, active: bool)

method Main() {
  var original := Profile("Ada", "member", true);
  var promoted := original.(role := "admin");
  assert promoted == Profile("Ada", "admin", true);
  assert original.role == "member";
  print promoted, " | ", original.role, "\n";
}
