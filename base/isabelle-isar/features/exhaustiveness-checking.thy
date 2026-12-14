theory ExhaustivenessChecking
  imports Main
begin

datatype traffic_light = Red | Yellow | Green

fun nextLight :: "traffic_light \<Rightarrow> traffic_light" where
  "nextLight Red = Green"
| "nextLight Green = Yellow"
| "nextLight Yellow = Red"

lemma "nextLight (nextLight (nextLight Red)) = Red"
  by simp

end
