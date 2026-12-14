class SecretCounter() {
  private var count : Nat = 0;

  public func next() : Nat {
    count += 1;
    count
  };
};

let counter = SecretCounter();
assert (counter.next() == 1);
assert (counter.next() == 2);
// counter.count // compile error: field count does not exist in public type
