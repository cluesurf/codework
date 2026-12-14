// FAUST statically types every signal as `int` or `float` and checks channel arity.
// Explicit `int(...)` casts enforce 32-bit integer arithmetic at compile time.
lineTotal(unitPrice, quantity) = int(unitPrice) * int(quantity);

// Channel mismatches (such as wiring 3 signals into a 2-input block) fail compilation:
// badTotal = (15, 3, 1) : (int, int : *);

// lineTotal(15, 3) -> 45
process = lineTotal(15, 3);
