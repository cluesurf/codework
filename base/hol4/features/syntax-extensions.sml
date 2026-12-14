open HolKernel boolLib bossLib arithmeticTheory;

val repeat_do_def = Define `
  repeat_do (n : num) (step : 'a -> 'a) (init : 'a) = FUNPOW step n init
`;

val _ = Parse.add_rule {
  term_name = "repeat_do",
  fixity = Parse.Prefix 450,
  pp_elements = [Parse.TOK "repeat", Parse.TM, Parse.TOK "times", Parse.TOK "do"],
  paren_style = Parse.OnlyIfNecessary,
  block_style = (Parse.AroundEachPhrase, (Parse.PP.CONSISTENT, 0))
};

val three_times = EVAL ``(repeat 3 times do (\total. total + 1n)) 0``;
val zero_times = EVAL ``(repeat 0 times do (\total. total + 1n)) 0``;
