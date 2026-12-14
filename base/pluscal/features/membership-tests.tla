---- MODULE AllowedRoles ----
AllowedRoles == {"admin", "editor", "viewer"}
IsAllowedRole(role) == role \in AllowedRoles

(* --algorithm CheckRole {
  variable allowed = FALSE;
  {
    Check: allowed := IsAllowedRole("editor");
  }
} *)
====
