var payload = 0;
var ready: atomic bool;
var observed = 0;

cobegin with (ref payload, ref observed) {
  {
    payload = 42;
    ready.write(true, order = memoryOrder.release);
  }
  {
    while !ready.read(order = memoryOrder.acquire) {
      // Wait for producer's release store to synchronize.
    }
    observed = payload;
  }
}

assert(observed == 42);
writeln(observed);
