From Coq Require Import List String DecimalString.
Import ListNotations.
Open Scope string_scope.

Class Renderable (A : Type) := {
  render : A -> string
}.

Record TextNode := MkTextNode { text_val : string }.
Record NumberNode := MkNumberNode { num_val : nat }.

Instance render_text : Renderable TextNode := { render := text_val }.
Instance render_number : Renderable NumberNode := {
  render := fun n => NilZero.string_of_uint (Nat.to_uint (num_val n))
}.

Inductive AnyRenderable : Type :=
| Pack : forall A : Type, Renderable A -> A -> AnyRenderable.

Definition pack {A : Type} `{Renderable A} (x : A) : AnyRenderable :=
  Pack A _ x.

Definition render_all (items : list AnyRenderable) : list string :=
  map (fun '(Pack _ inst x) => @render _ inst x) items.

Example rendered :
  render_all [pack (MkTextNode "hi"); pack (MkNumberNode 9)] = ["hi"; "9"] := eq_refl.
