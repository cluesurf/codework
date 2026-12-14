[String+] allowedRoles = ["admin", "editor", "viewer"];

Boolean isAllowedRole(String role) => role in allowedRoles;

shared void run() {
    print(isAllowedRole("editor"));
    print(isAllowedRole("guest"));
}
