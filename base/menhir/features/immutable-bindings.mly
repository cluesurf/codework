%{
let port = 8080
let next_port = port + 1
(* Reassigning port := 9090 is rejected at compile time because port is int, not int ref *)
%}

%token EOF
%start <int * int> prog
%%

prog:
  | EOF { (port, next_port) }
