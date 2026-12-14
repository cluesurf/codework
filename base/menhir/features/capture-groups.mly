%token <string> YEAR MONTH DAY
%token DASH EOF
%start <string> iso_date
%%

iso_date:
  | y = YEAR; DASH; m = MONTH; DASH; d = DAY; EOF {
      Printf.sprintf "%s/%s/%s" m d y
    }
