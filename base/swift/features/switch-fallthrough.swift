func permissions(for role: String) -> [String] {
    var grants: [String] = []
    switch role {
    case "admin":
        grants.append("delete")
        fallthrough
    case "editor":
        grants.append("write")
        fallthrough
    case "viewer":
        grants.append("read")
    default:
        break
    }
    return grants
}

print(permissions(for: "admin"))
print(permissions(for: "viewer"))
