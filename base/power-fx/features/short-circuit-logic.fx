// && skips Mod(dividend, divisor) when divisor = 0, avoiding a Div0 error
safeDivides(divisor: Number, dividend: Number): Boolean =
    divisor <> 0 && Mod(dividend, divisor) = 0;

// Behavioral probe used to verify || skips its right operand
probeSideEffect(): Boolean = {
    Set(probeCount, probeCount + 1);
    true
};

zeroSafe = safeDivides(0, 10); // false (no divide-by-zero)
exactDiv = safeDivides(5, 10); // true

verifyShortCircuit(): Boolean = {
    Set(probeCount, 0);
    true || probeSideEffect() // true, probeCount remains 0
};
