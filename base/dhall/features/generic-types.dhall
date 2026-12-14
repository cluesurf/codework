-- Parametric polymorphism quantifies explicitly over type parameters with forall.
let firstOrDefault
    : forall (a : Type) -> List a -> a -> a
    = \(a : Type) ->
      \(items : List a) ->
      \(fallback : a) ->
        merge
          { Some = \(head : a) -> head
          , None = fallback
          }
          (List/head a items)

let _ = assert : firstOrDefault Natural [ 10, 20 ] 0 === 10

let _ = assert : firstOrDefault Text ([] : List Text) "none" === "none"

in  firstOrDefault
