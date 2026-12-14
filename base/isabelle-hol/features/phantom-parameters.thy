theory PhantomParameters
  imports Main
begin

typedecl user_tag
typedecl order_tag

datatype 'tag tagged_id = TaggedId nat

fun nat_str :: "nat \<Rightarrow> string" where
  "nat_str n =
    (if n < 10 then [char_of (48 + n)]
     else nat_str (n div 10) @ [char_of (48 + n mod 10)])"

fun find_user :: "user_tag tagged_id \<Rightarrow> string" where
  "find_user (TaggedId n) = ''user#'' @ nat_str n"

(* Passing `TaggedId 7 :: order_tag tagged_id` to `find_user` fails type checking. *)
lemma find_user_seven:
  "find_user (TaggedId 7 :: user_tag tagged_id) = ''user#7''"
  by eval

end
