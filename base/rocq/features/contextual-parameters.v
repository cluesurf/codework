From Coq Require Import ZArith String DecimalString.
Open Scope string_scope.

Class Serializer (T : Type) := {
  serialize : T -> string
}.

Instance int_serializer : Serializer Z := {
  serialize := fun n => NilZero.string_of_int (Z.to_int n)
}.

Instance string_serializer : Serializer string := {
  serialize := fun s => """" ++ s ++ """"
}.

Definition encode {T : Type} `{Serializer T} (value : T) : string :=
  serialize value.

Example encode_int : encode 42%Z = "42" := eq_refl.
Example encode_str : encode "ok" = """ok""" := eq_refl.
