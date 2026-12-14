// Compile to WebAssembly via: menhir add.mly && dune build add.bc.wasm.js
%{
let add (a : int) (b : int) : int = a + b
%}

%token <int> INT
%token PLUS EOF
%start <int> sum
%%

sum:
  | a = INT; PLUS; b = INT; EOF { add a b }
  | EOF { add 20 22 }
