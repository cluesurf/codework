open HolKernel boolLib bossLib pred_setTheory stringTheory;

val allowed_roles_def = Define `
  allowed_roles = {"admin"; "editor"; "viewer"}
`;

val is_allowed_role_def = Define `
  is_allowed_role (role : string) <=> role IN allowed_roles
`;

val membership_verified = prove (
  ``is_allowed_role "editor" /\ ~(is_allowed_role "guest")``,
  EVAL_TAC
);
