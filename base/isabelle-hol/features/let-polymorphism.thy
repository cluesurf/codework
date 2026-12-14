theory LetPolymorphism
  imports Main
begin

(* HOL context bindings generalize type variables schematically; embedded
   Isabelle/ML supports Hindley-Milner polymorphic local let bindings. *)
context
begin

definition ident :: "'a \<Rightarrow> 'a" where
  "ident x = x"

definition pair_identity :: "int \<times> string" where
  "pair_identity = (ident 42, ident ''ok'')"

lemma pair_identity_check:
  "pair_identity = (42, ''ok'')"
  by (simp add: pair_identity_def ident_def)

end

ML \<open>
  val pairIdentity =
    let fun id x = x
    in (id 42, id "ok") end
\<close>

end
