theory FloatingPointNumbers
  imports Complex_Main "HOL-Library.Float"
begin

(* HOL-Library.Float encodes binary floats m * 2^e with verified real semantics. *)
definition approx_pi :: float where
  "approx_pi = Float 7074237752028440 (-51)"

definition radius_val :: float where
  "radius_val = Float 5 (-1)"

definition circle_area_float :: "float \<Rightarrow> float" where
  "circle_area_float r = approx_pi * r * r"

lemma radius_exact:
  "real_of_float radius_val = 5 / 2"
  by (simp add: radius_val_def powr_minus_one)

(* Isabelle/ML executes IEEE-754 double-precision arithmetic including Infinity and NaN. *)
ML \<open>
  fun circle_area r = 3.141592653589793 * r * r
  val area = circle_area 2.5
  val pos_inf = 1.0 / 0.0
  val nan_val = 0.0 / 0.0
  val nan_check = Real.isNan nan_val andalso not (Real.== (nan_val, nan_val))
\<close>

end
