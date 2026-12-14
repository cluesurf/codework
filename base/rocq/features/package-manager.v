(* Package manifest via opam (`hello-demo.opam`) and Dune (`dune-project`):
     (lang dune 3.8)
     (using coq 0.8)
     (name hello-demo)
   Build command:
     opam install . --deps-only && dune build *)
From Coq Require Import String.
Open Scope string_scope.

Definition package_name : string := "hello-demo".

Example package_check : package_name = "hello-demo" := eq_refl.
