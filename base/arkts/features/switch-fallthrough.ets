export function permissions(role: string): string[] {
  const granted: string[] = [];
  switch (role) {
    case "admin":
      granted.push("delete");
    case "editor":
      granted.push("write");
    case "viewer":
      granted.push("read");
      break;
    default:
      break;
  }
  return granted;
}

console.log(permissions("admin"));
console.log(permissions("viewer"));
