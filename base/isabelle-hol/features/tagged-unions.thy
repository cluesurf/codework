theory TaggedUnions
  imports Complex_Main
begin

datatype shape =
  Circle real
| Rect real real

definition area :: "shape \<Rightarrow> real" where
  "area s =
    (case s of
      Circle radius \<Rightarrow> pi * radius * radius
    | Rect width height \<Rightarrow> width * height)"

lemma area_check:
  "area (Circle 2) = 4 * pi \<and> area (Rect 3 4) = 12"
  by (simp add: area_def)

end
