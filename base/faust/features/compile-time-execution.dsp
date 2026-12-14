// FAUST evaluates recursive `case` definitions at compile time and embeds the
// resulting constant directly into the generated binary with zero runtime loops.
factorial = case {
    (0) => 1;
    (n) => n * factorial(n - 1);
};

// Evaluated during compilation to the constant 720
FACT_6 = factorial(6);

process = FACT_6;
