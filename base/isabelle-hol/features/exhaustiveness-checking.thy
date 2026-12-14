theory ExhaustivenessChecking
  imports Main
begin

datatype traffic_light = Red | Yellow | Green

function next_light :: "traffic_light \<Rightarrow> traffic_light" where
  "next_light Red = Green"
| "next_light Green = Yellow"
| "next_light Yellow = Red"
  by pat_completeness auto
termination by lexicographic_order

(* Omitting any constructor causes `pat_completeness` to leave an unproved goal. *)
lemma next_light_cycle:
  "next_light Red = Green \<and>
   next_light Green = Yellow \<and>
   next_light Yellow = Red"
  by simp

end
