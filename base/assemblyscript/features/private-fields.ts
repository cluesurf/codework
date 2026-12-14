export class SecretCounter {
  private count: i32 = 0;

  next(): i32 {
    this.count += 1;
    return this.count;
  }
}

const counter = new SecretCounter();
assert(counter.next() == 1);
assert(counter.next() == 2);
// Compile error: property `count` is private to SecretCounter.
// counter.count;
