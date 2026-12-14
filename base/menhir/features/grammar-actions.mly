%token <int> DIGITS
%token PLUS EOF
%start <int> sum_grammar
%%

sum_grammar:
  | left = DIGITS; PLUS; right = DIGITS; EOF {
      left + right
    }
