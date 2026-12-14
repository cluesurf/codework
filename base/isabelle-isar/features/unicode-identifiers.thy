theory UnicodeIdentifiers
  imports Complex_Main
begin

definition circleArea :: "real \<Rightarrow> real" where
  "circleArea radius =
    (let \<pi> = (3.14159 :: real);
         \<delta> = radius * radius
     in \<pi> * \<delta>)"

lemma "circleArea 2 = 12.56636"
  by (simp add: circleArea_def)

end
