%token <int> TEMP
%token EOF
%start <string> classify_temp
%%

classify_temp:
  | temp = TEMP; EOF {
      let tier =
        if temp >= 30 then "hot"
        else if temp >= 15 then "mild"
        else "cold"
      in
      tier
    }
