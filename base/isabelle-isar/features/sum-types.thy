theory SumTypes
  imports Complex_Main
begin

datatype shape = Circle real | Rectangle real real

fun area :: "shape \<Rightarrow> real" where
  "area (Circle r) = 3.1415925 * r * r"
| "area (Rectangle w h) = w * h"

lemma "area (Circle 2) = 12.56637 \<and> area (Rectangle 3 4) = 12"
  by simp

end
