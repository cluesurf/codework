actor Counter {
  private var value : Int = 0;

  public func increment(delta : Int) : async Int {
    value += delta;
    value
  };

  public query func current() : async Int {
    value
  };

  // External callers must message the actor via async calls; direct field reads
  // such as `counter.value` are rejected at compile time by actor isolation.
  public func runConcurrentDemo() : async Int {
    let first = increment(3);
    let second = increment(4);
    ignore (await first);
    ignore (await second);
    await current()
  };
};
