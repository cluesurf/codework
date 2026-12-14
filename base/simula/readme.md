# Simula

Simula 67 is a statically typed, garbage-collected object-oriented language built as a superset of ALGOL 60. It introduced classes, single inheritance, virtual procedures, reference variables, and cooperative coroutines for discrete-event simulation.

## Implementation notes

- Compiled ahead of time with GNU Cim (`cim`), which compiles separate `External Class` units (`code.sim`) into attribute and object files linked into the driver executable (`test.sim`).
- Each benchmark isolates pure class methods and data structures in `code.sim` and keeps argument/input handling and stdout formatting inside `test.sim`.
- `02-prime-sieve` uses `Long Real` (64-bit IEEE-754 double, exact integer precision up to `2^53`) to accumulate the prime sum without 32-bit integer overflow.
- `03-word-frequency` uses `InFile` streaming, ASCII lowercasing via `Rank`/`Char`, open-addressed hashing over `Text Array` entries, and deterministic mergesort.
- `04-matrix-multiplication` uses `Long Real Array` matrices with `i-k-j` traversal and `OutFix(value, 6, 0)` formatting.

## Trade-offs

- Clean class encapsulation and automatic garbage collection simplify heap structures without manual deallocation.
- Standard Simula 67 lacks built-in hash maps and portable command-line argument APIs, requiring custom array tables and standard-input parameter reading when targeting strict ISO Simula.
