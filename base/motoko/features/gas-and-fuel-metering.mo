import Cycles "mo:base/ExperimentalCycles";

// Internet Computer canisters meter execution in instructions and cycles;
// an explicit budget enforces deterministic fuel bounds per message.
actor MeteredEngine {
  public type RunResult = {
    #ok : { iterations : Nat; fuelRemaining : Nat };
    #outOfFuel;
  };

  public func spin(steps : Nat, fuelBudget : Nat) : async RunResult {
    ignore Cycles.available();
    var fuel : Nat = fuelBudget;
    var count : Nat = 0;
    while (count < steps) {
      if (fuel == 0) {
        return #outOfFuel;
      };
      fuel -= 1;
      count += 1;
    };
    #ok({ iterations = count; fuelRemaining = fuel })
  };
};
