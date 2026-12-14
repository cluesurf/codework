on isAllowedRole(roleName)
    return roleName is in {"admin", "editor", "viewer"}
end isAllowedRole

return {isAllowedRole("editor"), isAllowedRole("guest")}
