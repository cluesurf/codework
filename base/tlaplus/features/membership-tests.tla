---- MODULE MembershipTests ----

AllowedRoles == {"admin", "editor", "viewer"}

IsAllowedRole(role) == role \in AllowedRoles
====
