theory Destructuring
  imports Main
begin

datatype point = Point int int

definition describe_pair :: "point \<Rightarrow> string \<times> int \<Rightarrow> string \<times> int" where
  "describe_pair pt entry =
    (case pt of Point x y \<Rightarrow>
      let (name, score) = entry
      in (name, score + x + y))"

lemma destructuring_example:
  "describe_pair (Point 3 4) (''Ada'', 42) = (''Ada'', 49)"
  by (simp add: describe_pair_def)

value "describe_pair (Point 3 4) (''Ada'', 42)"

end
