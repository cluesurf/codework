StringList permissions(String role) {
  StringList perms = new StringList();
  switch (role) {
    case "admin":
      perms.append("delete");
    case "editor":
      perms.append("write");
    case "viewer":
      perms.append("read");
      break;
  }
  return perms;
}
