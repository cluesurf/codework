// Every multi-parameter FAUST function is curried and supports partial application.
// Binary operators also partially apply a fixed operand into a 1-input block.
formatCode(prefix, value) = prefix * 1000 + value;

// Partially apply `prefix = 1` (info level) to create `infoCode`
infoCode = formatCode(1);

// Operator partial application binds the right-hand multiplier
doubleSignal = *(2);

// infoCode(42) -> 1042, (21 : doubleSignal) -> 42
process = infoCode(42), (21 : doubleSignal);
