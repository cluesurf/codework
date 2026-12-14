theory ConditionalConformance
  imports Main
begin

class equatable =
  fixes eq_val :: "'a \<Rightarrow> 'a \<Rightarrow> bool"

instantiation int :: equatable
begin

definition eq_val_int :: "int \<Rightarrow> int \<Rightarrow> bool" where
  "eq_val_int x y \<longleftrightarrow> x = y"

instance ..

end

datatype 'a box = Box 'a
datatype opaque = Opaque

instantiation box :: (equatable) equatable
begin

fun eq_val_box :: "'a::equatable box \<Rightarrow> 'a box \<Rightarrow> bool" where
  "eq_val_box (Box x) (Box y) = eq_val x y"

instance ..

end

(* `eq_val (Box Opaque) (Box Opaque)` fails sort checking: opaque is not equatable. *)
lemma box_int_eq:
  "eq_val (Box (5 :: int)) (Box 5) \<and> \<not> eq_val (Box (5 :: int)) (Box 6)"
  by (simp add: eq_val_int_def)

end
