-- System F omega supports higher-kinded type parameters (Type -> Type).
let Functor
    : (Type -> Type) -> Type
    = \(F : Type -> Type) ->
        { map :
            forall (a : Type) -> forall (b : Type) -> (a -> b) -> F a -> F b
        }

let optionalFunctor
    : Functor Optional
    = { map =
          \(a : Type) ->
          \(b : Type) ->
          \(f : a -> b) ->
          \(value : Optional a) ->
            merge { Some = \(x : a) -> Some (f x), None = None b } value
      }

let mapped =
      optionalFunctor.map Natural Natural (\(x : Natural) -> x + 1) (Some 4)

let _ = assert : mapped === Some 5

in  { Functor, optionalFunctor, mapped }
