// dune-project: (lang dune 3.16) (name hello-demo)
// dune: (menhir (modules hello_demo)) (executable (name hello_demo))
// Build with: dune build
%token EOF
%start <string> prog
%%

prog:
  | EOF { "hello-demo" }
