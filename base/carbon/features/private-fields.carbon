library "private_fields";

class SecretCounter {
  private var count: i32;

  fn Make() -> SecretCounter {
    return {.count = 0};
  }

  fn Next[addr self: Self*]() -> i32 {
    self->count += 1;
    return self->count;
  }
}

fn VerifyPrivateField() -> (i32, i32) {
  var counter: SecretCounter = SecretCounter.Make();
  // Reading `counter.count` outside SecretCounter is a compile error.
  let first: i32 = counter.Next();
  let second: i32 = counter.Next();
  return (first, second);
}
