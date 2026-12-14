// Immutable shared types can cross actor boundaries; mutable objects cannot.
actor Worker {
  public type JobPacket = {
    id : Int;
  };

  type UnsafeCursor = {
    var offset : Nat;
  };

  public shared func runJob(packet : JobPacket) : async Int {
    packet.id
  };

  // Rejected at compile time because UnsafeCursor holds mutable non-shared state:
  // public shared func badJob(cursor : UnsafeCursor) : async Nat { cursor.offset };
};
