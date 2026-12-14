module {
  public type State = {
    #Created;
    #Funded;
    #Released;
    #Refunded;
  };

  public type EscrowError = {
    #Unauthorized;
    #InvalidTransition;
    #InvalidAmount;
  };

  public type EscrowResult = {
    #ok : State;
    #err : EscrowError;
  };

  public class EscrowStateMachine(
    buyerAccount : Text,
    sellerAccount : Text,
    arbiterAccount : Text,
    escrowAmount : Nat
  ) {
    let buyer : Text = buyerAccount;
    let seller : Text = sellerAccount;
    let arbiter : Text = arbiterAccount;
    let amount : Nat = escrowAmount;
    var state : State = #Created;

    public func currentState() : State {
      state
    };

    public func fund(caller : Text, depositAmount : Nat) : EscrowResult {
      switch (state) {
        case (#Created) {
          if (caller != buyer) { return #err(#Unauthorized) };
          if (depositAmount != amount) { return #err(#InvalidAmount) };
          state := #Funded;
          #ok(state)
        };
        case (_) { #err(#InvalidTransition) };
      }
    };

    public func release(caller : Text) : EscrowResult {
      switch (state) {
        case (#Funded) {
          if (caller != buyer and caller != arbiter) { return #err(#Unauthorized) };
          state := #Released;
          #ok(state)
        };
        case (_) { #err(#InvalidTransition) };
      }
    };

    public func refund(caller : Text) : EscrowResult {
      switch (state) {
        case (#Funded) {
          if (caller != seller and caller != arbiter) { return #err(#Unauthorized) };
          state := #Refunded;
          #ok(state)
        };
        case (_) { #err(#InvalidTransition) };
      }
    };
  };
};
