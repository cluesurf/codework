module HigherKindedParameters

open FStar.Tactics.Typeclasses

class functor (f : Type0 -> Type0) = {
  fmap : #a:Type0 -> #b:Type0 -> (a -> b) -> f a -> f b;
}

instance functor_option : functor option = {
  fmap = (fun #a #b transform opt ->
    match opt with
    | None -> None
    | Some x -> Some (transform x));
}

let incremented : option int = fmap (fun x -> x + 1) (Some 4)
