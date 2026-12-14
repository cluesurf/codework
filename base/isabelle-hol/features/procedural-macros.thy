theory ProceduralMacros
  imports Main
begin

record point =
  px :: int
  py :: int

(* Procedural metaprogramming in Isabelle/ML emits HOL getter definitions
   for each record field at theory compilation time. *)
local_setup \<open>
  let
    fun define_getter (getter_name, field_const) lthy =
      let
        val rhs = Syntax.read_term lthy field_const
        val (_, lthy') =
          Local_Theory.define ((Binding.name getter_name, NoSyn),
            ((Thm.def_binding (Binding.name getter_name), []), rhs)) lthy
      in lthy' end
  in
    fold define_getter [("get_x", "px"), ("get_y", "py")]
  end
\<close>

lemma generated_getters:
  "get_x \<lparr> px = 3, py = 8 \<rparr> = 3 \<and> get_y \<lparr> px = 3, py = 8 \<rparr> = 8"
  by (simp add: get_x_def get_y_def)

end
