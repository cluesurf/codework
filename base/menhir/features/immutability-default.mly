%{
let base = 10
let next = base + 5

let run_demo () =
  let counter = ref 0 in
  counter := !counter + 1;
  counter := !counter + 1;
  (base, next, !counter)
%}

%token EOF
%start <int * int * int> prog
%%

prog:
  | EOF { run_demo () }
