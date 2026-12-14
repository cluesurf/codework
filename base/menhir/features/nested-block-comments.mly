%{
(* Outer comment wrapping an older rule helper
   (* Inner disabled calculation: let active_value () = 13 + 29 *)
   End of outer comment *)
let active_value () = 42
%}

%token EOF
%start <int> prog
%%

prog:
  | EOF {
      (* Disabled branch (* nested comment: 0 *) still commented *)
      active_value ()
    }
