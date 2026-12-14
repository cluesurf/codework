theory UnicodeIdentifiers
  imports Complex_Main
begin

(* Isabelle encodes Greek Unicode identifiers as \<pi> and \<delta>,
   rendered as π and δ in Isabelle/jEdit and typeset documents. *)
definition circle_area :: "real \<Rightarrow> real" where
  "circle_area radius =
    (let \<pi> = (314159 / 100000 :: real);
         \<delta> = radius * radius
     in \<pi> * \<delta>)"

lemma circle_area_examples:
  "circle_area 2 = 1256636 / 100000 \<and>
   circle_area 1 = 314159 / 100000"
  by (simp add: circle_area_def)

end
