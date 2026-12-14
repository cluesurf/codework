%token EOF
%start <int * string> prog
%%

prog:
  | EOF {
      let id x = x in
      (id 42, id "ok")
    }
