theory DistinctWrappers
  imports Complex_Main
begin

datatype celsius = Celsius real
datatype fahrenheit = Fahrenheit real

fun is_boiling :: "celsius \<Rightarrow> bool" where
  "is_boiling (Celsius degrees) \<longleftrightarrow> degrees \<ge> 100"

(* Both `is_boiling 100` and `is_boiling (Fahrenheit 100)` fail static type checking. *)
lemma boiling_check:
  "is_boiling (Celsius 100)"
  by simp

end
