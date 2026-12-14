theory ConstructorPatterns
  imports Complex_Main
begin

datatype shape = Circle real | Rect real real

fun area :: "shape \<Rightarrow> real" where
  "area (Circle r) = pi * r * r"
| "area (Rect w h) = w * h"

lemma "area (Rect 3 4) = 12"
  by simp

end
