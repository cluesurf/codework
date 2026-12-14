%token WORD EOF
%start <string> log_here
%%

log_here:
  | WORD; EOF {
      let pos = $startpos in
      Printf.sprintf "%s:%d (grammar %s:%d)" __FILE__ __LINE__ pos.Lexing.pos_fname pos.Lexing.pos_lnum
    }
