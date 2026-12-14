module OrPatterns

let is_weekend (day : string) : bool =
  match day with
  | "Sat" | "Sun" -> true
  | _ -> false

let verify_weekend () : Lemma
  (is_weekend "Sat" == true /\
   is_weekend "Sun" == true /\
   is_weekend "Mon" == false) = ()
