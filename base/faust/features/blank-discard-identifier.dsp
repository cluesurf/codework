// In FAUST, `!` (cut) discards a signal channel and `_` (identity) passes it through.
secondValue = !, _;

// Unpack two-channel pairs by discarding the first channel and keeping the second
firstPair = (10, 42) : secondValue;
secondPair = (7, 99) : secondValue;

// Outputs: 42, 99
process = firstPair, secondPair;
