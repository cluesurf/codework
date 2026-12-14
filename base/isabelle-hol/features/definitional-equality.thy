theory DefinitionalEquality
  imports Main
begin

(* Pure equates alpha-beta-eta convertible terms directly by refl. *)
lemma beta_definitional:
  "(\<lambda>x. x + (3 :: nat)) 2 = 2 + 3"
  by (rule refl)

(* Normalization-by-evaluation reduces closed computational equations automatically. *)
lemma arith_normal_form:
  "(2 + 3 :: nat) = 5"
  by normalization

lemma append_normal_form:
  "[1, 2 :: nat] @ [3] = [1, 2, 3]"
  by normalization

end
