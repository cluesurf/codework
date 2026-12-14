# Public bindings in KCL are immutable; `_`-prefixed local bindings allow updates.
base: int = 10
nextValue: int = base + 5
# base = 20  # error: immutable variable cannot be reassigned

_counter = 0
_counter += 1
_counter += 1
count: int = _counter

assert base == 10
assert nextValue == 15
assert count == 2
