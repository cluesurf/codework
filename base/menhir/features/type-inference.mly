%token <int> INT
%token COMMA EOF
%start <int> sum_doubled
%%

sum_doubled:
  | items = separated_list(COMMA, INT); EOF {
      let nums = if items = [] then [1; 2; 3] else items in
      let doubled = List.map (fun x -> x * 2) nums in
      List.fold_left ( + ) 0 doubled
    }
