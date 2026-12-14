module Membership

bool isAllowedRole(str role) {
    return role in ["admin", "editor", "viewer"];
}
