// Orthogonal persistence preserves stable state across canister upgrades/restarts.
actor OrderWorkflow {
  stable var lastOrderId : Nat = 0;
  stable var charges : Nat = 0;
  stable var step1Done : Bool = false;
  stable var status : Text = "";

  public func chargeAndShip(orderId : Nat) : async { charges : Nat; status : Text } {
    if (lastOrderId != orderId) {
      lastOrderId := orderId;
      charges := 0;
      step1Done := false;
      status := "";
    };
    if (not step1Done) {
      charges += 1;
      step1Done := true;
      status := "charged";
      // Simulated restart returns after checkpointing step 1 in stable memory.
      return { charges; status };
    };
    status := status # "->shipped";
    { charges; status }
  };
};
