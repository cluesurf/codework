%{
let line_total (unit_price : int) (quantity : int) : int =
  unit_price * quantity
%}

%token <int> INT
%token TIMES EOF
%start <int> total
%%

total:
  | price = INT; TIMES; qty = INT; EOF { line_total price qty }
  | EOF { line_total 15 3 }
