Class Functor (F : Type -> Type) := {
  fmap : forall {A B : Type}, (A -> B) -> F A -> F B
}.

Instance option_functor : Functor option := {
  fmap := fun A B fn opt =>
    match opt with
    | Some x => Some (fn x)
    | None => None
    end
}.

Example map_some : fmap (fun x => x + 1) (Some 4) = Some 5 := eq_refl.
Example map_none : fmap (fun x => x + 1) None = None := eq_refl.
