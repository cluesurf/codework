// FAUST resolves free identifiers lexically at their definition site, not the call site.
base = 10;
addBase(x) = x + base;

// Local `base = 100` in the caller's `with` block does not shadow `base` inside `addBase`.
caller = addBase(5) with {
    base = 100;
};

// caller -> 15 (uses outer base = 10 rather than caller's local base = 100)
process = caller;
