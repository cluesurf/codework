theory SelectiveImports
  imports Main
begin

definition stat_min :: "int \<Rightarrow> int \<Rightarrow> int" where
  "stat_min a b = (if a \<le> b then a else b)"

definition stat_max :: "int \<Rightarrow> int \<Rightarrow> int" where
  "stat_max a b = (if a \<ge> b then a else b)"

definition stat_abs :: "int \<Rightarrow> int" where
  "stat_abs x = (if x < 0 then -x else x)"

(* Hide `stat_abs` from unqualified lookup while keeping `stat_min` and `stat_max`. *)
hide_const (open) stat_abs

lemma selective_bounds:
  "stat_min 3 7 = 3 \<and> stat_max 3 7 = 7"
  by (simp add: stat_min_def stat_max_def)

end
