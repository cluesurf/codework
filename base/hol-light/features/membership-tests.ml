(* Native infix IN tests set membership directly in HOL Light's set theory. *)
let role_INDUCT, role_RECURSION =
  define_type "role = Admin | Editor | Viewer | Guest";;

let ROLE_DISTINCT = distinctness "role";;

let is_allowed_role = new_definition
  `is_allowed_role r <=> r IN {Admin; Editor; Viewer}`;;

let EDITOR_ALLOWED = prove
  (`is_allowed_role Editor`,
   REWRITE_TAC[is_allowed_role; IN_INSERT; NOT_IN_EMPTY]);;

let GUEST_DENIED = prove
  (`~(is_allowed_role Guest)`,
   REWRITE_TAC[is_allowed_role; IN_INSERT; NOT_IN_EMPTY; ROLE_DISTINCT]);;
