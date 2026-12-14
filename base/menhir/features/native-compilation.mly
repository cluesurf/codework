// Build native binary: menhir hello.mly && ocamlopt -O2 hello.mli hello.ml main.ml -o hello
%token EOF
%start <string> main
%%

main:
  | EOF { "Hello, Ada!" }
