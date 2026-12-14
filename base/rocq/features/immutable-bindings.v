Definition port : nat := 8080.
Definition next_port : nat := port + 1.

Example next_port_value : next_port = 8081 := eq_refl.

(* Rebinding or reassigning an existing constant is rejected at compile time. *)
Fail Definition port : nat := 9090.
