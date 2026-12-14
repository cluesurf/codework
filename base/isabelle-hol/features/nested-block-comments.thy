theory NestedBlockComments
  imports Main
begin

(* Outer block comment disabling an earlier candidate definition:
   (* Inner block comment around a disabled expression:
      definition disabled_value :: int where "disabled_value = 99"
   *)
   The outer comment stays active until its matching closing delimiter.
*)
definition active_value :: int where
  "active_value = 42"

lemma active_value_check:
  "active_value = 42"
  by (simp add: active_value_def)

value "active_value"

end
