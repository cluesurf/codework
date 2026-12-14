theory EmbeddedForeignCodeBlocks
  imports Main "HOL-Library.Code_Target_Int"
begin

definition add_fast :: "int \<Rightarrow> int \<Rightarrow> int" where
  "add_fast a b = a + b"

code_printing
  constant add_fast \<rightharpoonup>
    (SML) "(fn a => fn b => IntInf.+ (a, b))"

ML \<open>
  fun addFast (a : int, b : int) : int = a + b
  val check_pos = addFast (7, 5)
  val check_neg = addFast (~3, 9)
\<close>

lemma add_fast_examples:
  "add_fast 7 5 = 12 \<and> add_fast (-3) 9 = 6"
  by (simp add: add_fast_def)

end
