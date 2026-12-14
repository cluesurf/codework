@0xee64b2422f319677;

# Bool is a distinct 1-bit type accepting only true or false (never integers).
struct FlagState {
  isReady @0 :Bool = true;
  hasError @1 :Bool = false;
  canProceed @2 :Bool = true;
  blocked @3 :Bool = false;
}

interface FlagLogic {
  evaluate @0 (isReady :Bool, hasError :Bool) -> (canProceed :Bool, blocked :Bool);
}

const sampleFlags :FlagState = (
  isReady = true,
  hasError = false,
  canProceed = true,
  blocked = false
);
