%token <string> NAME
%token <int> YEAR
%token EOF
%start <string * int> record_pair
%%

record_pair:
  | name = NAME; year = YEAR; EOF {
      let pair = (name, year) in
      (fst pair, snd pair)
    }
  | EOF {
      let pair = ("Ada", 1843) in
      (fst pair, snd pair)
    }
