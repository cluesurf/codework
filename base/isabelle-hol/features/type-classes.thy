theory TypeClasses
  imports Main
begin

class printable =
  fixes render :: "'a \<Rightarrow> string"

fun nat_str :: "nat \<Rightarrow> string" where
  "nat_str n =
    (if n < 10 then [char_of (48 + n)]
     else nat_str (n div 10) @ [char_of (48 + n mod 10)])"

instantiation int :: printable
begin

definition render_int :: "int \<Rightarrow> string" where
  "render_int n = (if n < 0 then ''-'' @ nat_str (nat (-n)) else nat_str (nat n))"

instance ..

end

instantiation bool :: printable
begin

definition render_bool :: "bool \<Rightarrow> string" where
  "render_bool b = (if b then ''true'' else ''false'')"

instance ..

end

definition format_pair :: "'a::printable \<Rightarrow> 'b::printable \<Rightarrow> string" where
  "format_pair a b = render a @ '', '' @ render b"

lemma format_pair_check:
  "format_pair (7 :: int) True = ''7, true''"
  by eval

end
