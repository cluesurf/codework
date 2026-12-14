// Public API file declares the exported module signature;
// unlisted helpers stay private inside the matching `impl` file.
package Counter api;

class Counter {
  private var count: i32;

  fn Zero() -> Counter {
    return {.count = 0};
  }

  fn Inc[self: Self]() -> Counter {
    return {.count = self.count + 1};
  }

  fn Value[self: Self]() -> i32 {
    return self.count;
  }

  // Private helper is hidden from callers importing package Counter.
  private fn Reset[addr self: Self*]() {
    self->count = 0;
  }
}
