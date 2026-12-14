class SecretCounter {
  var count: num;

  new() {
    this.count = 0;
  }

  pub next(): num {
    this.count = this.count + 1;
    return this.count;
  }
}

let counter = new SecretCounter();
assert(counter.next() == 1);
assert(counter.next() == 2);
// counter.count is private and inaccessible outside SecretCounter
