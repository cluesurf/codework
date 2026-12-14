(* `coqc` compiles terms into portable bytecode inside `.vo` files and
   evaluates them directly on Rocq's built-in bytecode virtual machine. *)
From Coq Require Import String.
Open Scope string_scope.

Definition greet (name : string) : string :=
  "Hello, " ++ name ++ "!".

Theorem greet_ada_vm : greet "Ada" = "Hello, Ada!".
Proof.
  vm_compute. reflexivity.
Qed.
