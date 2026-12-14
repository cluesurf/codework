(* Build configuration in `_CoqProject`:
     -Q . GreetCli
     GreetCli.v
   Generate Makefile and build with the integrated toolchain:
     coq_makefile -f _CoqProject -o Makefile && make *)
From Coq Require Import String.
Open Scope string_scope.

Definition greet_cli : string := "greet-cli ready".

Example cli_ready : greet_cli = "greet-cli ready" := eq_refl.
