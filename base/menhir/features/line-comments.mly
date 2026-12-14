// Double a parsed integer inside a Menhir grammar rule
%token <int> INT
%token EOF
%start <int> double_value
%%

double_value:
  | n = INT; EOF {
      2 * n // multiply the matched token value by 2
    }
