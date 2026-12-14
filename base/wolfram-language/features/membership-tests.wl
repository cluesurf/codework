(* MemberQ checks whether a value appears in a collection *)
allowedRoles = {"admin", "editor", "viewer"};
isAllowedRole[role_String] := MemberQ[allowedRoles, role];

Print[isAllowedRole["editor"]]; (* True *)
Print[isAllowedRole["guest"]];  (* False *)
