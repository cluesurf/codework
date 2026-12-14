theory SumTypes
  imports Complex_Main
begin

datatype shape =
  Circle real
| Rectangle real real

fun area :: "shape \<Rightarrow> real" where
  "area (Circle r) = pi * r * r"
| "area (Rectangle w h) = w * h"

lemma area_examples:
  "area (Circle 2) = 4 * pi \<and> area (Rectangle 3 4) = 12"
  by simp

end
