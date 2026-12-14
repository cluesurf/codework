actor Counter {
  public type Message = {
    #inc;
    #get;
  };

  private var count : Nat = 0;

  public func dispatch(message : Message) : async ?Nat {
    switch (message) {
      case (#inc) {
        count += 1;
        null
      };
      case (#get) {
        ?count
      };
    }
  };

  public func runDemo() : async ?Nat {
    ignore (await dispatch(#inc));
    ignore (await dispatch(#inc));
    await dispatch(#get)
  };
};
