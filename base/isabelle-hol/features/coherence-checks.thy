theory CoherenceChecks
  imports Main
begin

class summarizable =
  fixes summarize :: "'a \<Rightarrow> string"

datatype score = Score nat

fun nat_str :: "nat \<Rightarrow> string" where
  "nat_str n =
    (if n < 10 then [char_of (48 + n)]
     else nat_str (n div 10) @ [char_of (48 + n mod 10)])"

instantiation score :: summarizable
begin

fun summarize_score :: "score \<Rightarrow> string" where
  "summarize_score (Score n) = ''score: '' @ nat_str n"

instance ..

end

(* Declaring a second `instantiation score :: summarizable` is rejected
   statically by Isabelle's global type-class arity table. *)
lemma summarize_ten:
  "summarize (Score 10) = ''score: 10''"
  by eval

end
