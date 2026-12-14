theory ComplexNumbers
  imports Complex_Main
begin

definition first_z :: complex where
  "first_z = Complex 3 4"

definition second_z :: complex where
  "second_z = Complex 1 (-2)"

lemma complex_sum:
  "first_z + second_z = Complex 4 2"
  by (simp add: first_z_def second_z_def)

lemma complex_product:
  "first_z * second_z = Complex 11 (-2)"
  by (simp add: first_z_def second_z_def)

lemma complex_magnitude:
  "cmod first_z = 5"
  unfolding first_z_def cmod_def
  by (rule real_sqrt_unique) simp_all

end
