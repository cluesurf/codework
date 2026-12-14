// FAUST `case` matches compile-time structural patterns, paired with `select2`
// for numeric score tiers (3 = perfect, 2 = strong, 1 = passing, 0 = retry).
classifyScore = case {
    (100) => 3;
    (s) => select2(s >= 60, 0, select2(s >= 80, 1, 2));
};

// classifyScore(100) -> 3, (88) -> 2, (65) -> 1, (42) -> 0
process = classifyScore(100), classifyScore(88), classifyScore(65), classifyScore(42);
