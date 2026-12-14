-- Rank-2 polymorphism instantiates a polymorphic callback at multiple types.
let applyToBoth
    : (forall (a : Type) -> List a -> Natural) ->
      List Natural ->
      List Text ->
      { first : Natural, second : Natural }
    = \(transform : forall (a : Type) -> List a -> Natural) ->
      \(numbers : List Natural) ->
      \(words : List Text) ->
        { first = transform Natural numbers
        , second = transform Text words
        }

let result = applyToBoth List/length [ 1, 2, 3 ] [ "a", "b" ]

let _ = assert : result === { first = 3, second = 2 }

in  { applyToBoth, result }
