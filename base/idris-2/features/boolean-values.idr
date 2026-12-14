module BooleanValues

isReady : Bool
isReady = True

hasError : Bool
hasError = False

canProceed : Bool
canProceed = isReady && not hasError

hasFailure : Bool
hasFailure = not isReady || hasError

comparisonFalse : Bool
comparisonFalse = False || (3 > 5)

-- Passing an Int like `1` where `Bool` is expected fails typechecking.
