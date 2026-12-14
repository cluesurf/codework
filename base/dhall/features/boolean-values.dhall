-- Bool is a distinct static type; Natural literals like 1 are never truthy.
let isReady : Bool = True

let hasError : Bool = False

let not
    : Bool -> Bool
    = \(flag : Bool) -> flag == False

let gt
    : Natural -> Natural -> Bool
    = \(a : Natural) -> \(b : Natural) -> Natural/isZero (Natural/subtract b a) == False

let canProceed = isReady && not hasError

let hasProblem = not isReady || hasError

let orderedCheck = False || gt 3 5

let _ = assert : canProceed === True

let _ = assert : hasProblem === False

let _ = assert : orderedCheck === False

in  { isReady, hasError, canProceed, hasProblem, orderedCheck }
