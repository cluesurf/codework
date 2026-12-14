from std.collections import List


fn is_allowed_role(role: String) -> Bool:
    var roles: List[String] = ["admin", "editor", "viewer"]
    return role in roles


fn main():
    print(is_allowed_role("editor"))
    print(is_allowed_role("guest"))
