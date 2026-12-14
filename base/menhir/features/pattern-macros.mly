%{
let eval_unless cond action =
  if not cond then action ()
%}

%token <bool> FLAG
%token <int> INT
%token UNLESS EOF
%start <int> prog
%%

%inline unless_rule(COND, BODY):
  | UNLESS; c = COND; v = BODY { (c, v) }

prog:
  | a = unless_rule(FLAG, INT); b = unless_rule(FLAG, INT); EOF {
      let total = ref 0 in
      eval_unless (fst a) (fun () -> total := snd a);
      eval_unless (fst b) (fun () -> total := snd b);
      !total
    }
