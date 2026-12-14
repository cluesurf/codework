theory Enums
  imports Main
begin

datatype traffic_light = Red | Yellow | Green

fun next_light :: "traffic_light \<Rightarrow> traffic_light" where
  "next_light Red = Green"
| "next_light Green = Yellow"
| "next_light Yellow = Red"

lemma traffic_cycle:
  "next_light Red = Green \<and>
   next_light Green = Yellow \<and>
   next_light Yellow = Red"
  by simp

value "next_light Red"

end
