theory ImmutableBindings
  imports Main
begin

definition port :: nat where
  "port = 8080"

definition next_port :: nat where
  "next_port = port + 1"

(* Reassigning or redefining `port` is rejected by Isabelle as a
   duplicate constant declaration error. *)
lemma next_port_value:
  "next_port = 8081"
  by (simp add: next_port_def port_def)

value "next_port"

end
