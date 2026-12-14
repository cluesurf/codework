let isReady : Bool = true;
let hasError : Bool = false;

let canProceed : Bool = isReady and not hasError;
let shouldStop : Bool = not isReady or hasError;
let comparison : Bool = false or (3 > 5);

assert (canProceed);
assert (not shouldStop);
assert (not comparison);
// if (1) { true } else { false } // compile error: Bool required, Nat is not truthy
