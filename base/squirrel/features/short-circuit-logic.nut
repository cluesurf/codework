local probeCount = 0;

function probeSideEffect() {
    probeCount++;
    return true;
}

function safeDivides(divisor, dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

local a = safeDivides(0, 10);
local b = true || probeSideEffect();
print(a + " " + b + " probes=" + probeCount + "\n");
