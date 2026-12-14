theory RecursiveTypes
  imports Main
begin

datatype int_list = Empty | Cons int int_list

fun sum_int_list :: "int_list \<Rightarrow> int" where
  "sum_int_list Empty = 0"
| "sum_int_list (Cons head tail) = head + sum_int_list tail"

lemma sum_int_list_examples:
  "sum_int_list (Cons 1 (Cons 2 (Cons 3 Empty))) = 6 \<and>
   sum_int_list Empty = 0"
  by simp

value "sum_int_list (Cons 1 (Cons 2 (Cons 3 Empty)))"

end
