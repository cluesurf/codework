theory DefinitionalEquality
  imports Main
begin

lemma beta_refl: "(\<lambda>x :: nat. x) 5 = 5"
  by (rule refl)

lemma add_norm: "2 + (3 :: nat) = 5"
  by normalization

lemma append_norm: "[1, 2 :: nat] @ [3] = [1, 2, 3]"
  by normalization

end
