theory TypedHoles
  imports Main
begin

lemma apply_twice_hole:
  fixes f :: "int \<Rightarrow> int"
    and x :: int
  shows "\<exists>r. r = f (?hole :: int)"
proof -
  (* Inspecting ?hole reports expected type int with f :: int => int and x :: int in scope. *)
  have "f (f x) = f (f x)" by (rule refl)
  thus ?thesis by blast
qed

end
