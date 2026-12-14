theory ImmutableBindings
  imports Main
begin

definition port :: nat where
  "port = 8080"

definition nextPort :: nat where
  "nextPort = port + 1"

(* Reassigning port = 9090 is rejected; constants are immutable definitions. *)
lemma "nextPort = 8081"
  by (simp add: nextPort_def port_def)

end
