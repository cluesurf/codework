IsAllowedRole := role -> role in ["admin", "editor", "viewer"];

Print(IsAllowedRole("editor"), "\n");
Print(IsAllowedRole("guest"), "\n");
