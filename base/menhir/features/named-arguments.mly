%{
let connect ~host ~port ~tls =
  let scheme = if tls then "https" else "http" in
  Printf.sprintf "%s://%s:%d" scheme host port
%}

%token EOF
%start <string> endpoint
%%

endpoint:
  | EOF { connect ~tls:true ~port:443 ~host:"example.com" }
