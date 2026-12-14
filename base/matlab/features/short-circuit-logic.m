% Scalar && and || skip evaluating their right operand once the outcome is fixed
assert(~safeDivides(0, 10));
assert(safeDivides(5, 10));
assert(verifyShortCircuit() == 0);

function ok = safeDivides(divisor, dividend)
    ok = (divisor ~= 0) && (mod(dividend, divisor) == 0);
end

function probes = verifyShortCircuit()
    probeCount = 0;

    function hit = probeSideEffect()
        probeCount = probeCount + 1;
        hit = true;
    end

    outcome = true || probeSideEffect();
    assert(outcome);
    probes = probeCount;
end
