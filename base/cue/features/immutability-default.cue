// All CUE bindings are immutable by default; derived values compose monotonically without mutation.
base: 10
next: base + 5 // 15

// Instead of mutating a counter in place, CUE derives each step declaratively.
_step0: 0
_step1: _step0 + 1
count:  _step1 + 1 // 2
