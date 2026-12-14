func safeDivides(divisor : Int, dividend : Int) : Bool {
  divisor != 0 and (dividend % divisor == 0)
};

var probeCount : Nat = 0;

func probeSideEffect() : Bool {
  probeCount += 1;
  true
};

let divided : Bool = safeDivides(0, 10);
let skipped : Bool = true or probeSideEffect();

assert (not divided);
assert (skipped and probeCount == 0);
