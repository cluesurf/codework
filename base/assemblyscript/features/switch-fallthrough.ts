export function permissions(role: string): Array<string> {
  const granted = new Array<string>();
  switch (role) {
    case "admin":
      granted.push("delete");
    case "editor":
      granted.push("write");
    case "viewer":
      granted.push("read");
      break;
  }
  return granted;
}

const adminRights = permissions("admin");
const viewerRights = permissions("viewer");
assert(adminRights.length == 3 && adminRights[0] == "delete" && adminRights[2] == "read");
assert(viewerRights.length == 1 && viewerRights[0] == "read");
