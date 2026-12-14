module BooleanValues exposing (canProceed, comparison, isBlocked)


isReady : Bool
isReady =
    True


hasError : Bool
hasError =
    False


-- Elm treats `Bool` as strictly distinct from `Int`; `1 && True` fails to compile.
canProceed : Bool
canProceed =
    isReady && not hasError


isBlocked : Bool
isBlocked =
    not isReady || hasError


comparison : Bool
comparison =
    False || (3 > 5)
