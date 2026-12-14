theory OperatorOverloading
  imports Main
begin

datatype vec2 = Vec2 int int

instantiation vec2 :: plus
begin

fun plus_vec2 :: "vec2 \<Rightarrow> vec2 \<Rightarrow> vec2" where
  "plus_vec2 (Vec2 x1 y1) (Vec2 x2 y2) = Vec2 (x1 + x2) (y1 + y2)"

instance ..

end

lemma vec2_add_example:
  "Vec2 1 2 + Vec2 3 4 = Vec2 4 6"
  by simp

value "Vec2 1 2 + Vec2 3 4"

end
