From Coq Require Import String DecimalString.
Open Scope string_scope.

(* Record construction permits explicit named fields in any order. *)
Record ConnectArgs := MkConnectArgs {
  host : string;
  port : nat;
  tls : bool
}.

Definition connect (args : ConnectArgs) : string :=
  let scheme := if tls args then "https" else "http" in
  scheme ++ "://" ++ host args ++ ":" ++ NilZero.string_of_uint (Nat.to_uint (port args)).

Definition endpoint : string :=
  connect {| tls := true; port := 443; host := "example.com" |}.

Example connect_url : endpoint = "https://example.com:443" := eq_refl.
