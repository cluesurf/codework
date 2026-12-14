string *permissions(string role) {
  string *out = ({});
  switch (role) {
    case "admin":
      out += ({ "delete" });
    case "editor":
      out += ({ "write" });
    case "viewer":
      out += ({ "read" });
      break;
  }
  return out;
}
