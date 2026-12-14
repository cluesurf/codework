// FAUST enforces zero ambient I/O: no clock, filesystem, network, or env primitives exist.
// Every value enters explicitly through function parameters or declared signal ports.
sanitizer = environment {
    // Pure, deterministic clamping of a scalar input into [0.0, 1.0]
    normalizeLevel(x) = max(0.0, min(1.0, x));
};

// Always evaluates to 0.75 with zero hidden I/O capabilities
process = sanitizer.normalizeLevel(0.75);
