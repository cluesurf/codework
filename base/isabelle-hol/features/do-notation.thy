theory DoNotation
  imports Main "HOL-Library.Monad_Syntax"
begin

definition parse_digit :: "char \<Rightarrow> int option" where
  "parse_digit c =
    (let code = (of_char c :: nat)
     in if code \<ge> of_char (CHR ''0'') \<and> code \<le> of_char (CHR ''9'')
        then Some (int (code - of_char (CHR ''0'')))
        else None)"

fun parse_int_acc :: "int \<Rightarrow> string \<Rightarrow> int option" where
  "parse_int_acc acc [] = Some acc"
| "parse_int_acc acc (c # cs) = do {
     d \<leftarrow> parse_digit c;
     parse_int_acc (acc * 10 + d) cs
   }"

definition parse_int :: "string \<Rightarrow> int option" where
  "parse_int s = (if s = [] then None else parse_int_acc 0 s)"

definition add_parsed :: "string \<Rightarrow> string \<Rightarrow> int option" where
  "add_parsed a b = do {
     x \<leftarrow> parse_int a;
     y \<leftarrow> parse_int b;
     Some (x + y)
   }"

lemma add_parsed_examples:
  "add_parsed ''12'' ''30'' = Some 42 \<and> add_parsed ''12'' ''bad'' = None"
  by eval

end
