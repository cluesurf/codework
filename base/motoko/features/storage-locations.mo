import Array "mo:base/Array";

// Motoko distinguishes persistent stable storage, ephemeral local memory copies,
// and immutable incoming message arguments.
actor ScoreLedger {
  stable var scores : [Nat] = [10];

  public query func previewCopy(calldata : [Nat]) : async Nat {
    let scoresCopy : [var Nat] = Array.thaw<Nat>(scores);
    let overrideValue : Nat = if (calldata.size() > 0) { calldata[0] } else { 50 };
    scoresCopy[0] := overrideValue;
    scoresCopy[0]
  };

  public func updatePersistent() : async Nat {
    let mutableScores : [var Nat] = Array.thaw<Nat>(scores);
    mutableScores[0] := 99;
    scores := Array.freeze<Nat>(mutableScores);
    scores[0]
  };
};
