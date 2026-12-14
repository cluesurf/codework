%{
let letter = 'A'
let omega = Uchar.of_int 0x03A9
let scalar_codes () = (Char.code letter, Uchar.to_int omega)
%}

%token EOF
%start <int * int> prog
%%

prog:
  | EOF { scalar_codes () }
