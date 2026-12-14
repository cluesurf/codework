module AliasPatterns

let inspect (pair : int & int) : int & (int & int) =
  let whole = pair in
  match whole as scrutinee returns (res:(int & (int & int)){snd res == scrutinee}) with
  | (x, y) -> (x + y, whole)

let verify_inspect () : Lemma
  (inspect (3, 7) == (10, (3, 7)) /\
   inspect (0, 5) == (5, (0, 5))) = ()
