fn safeDivides(divisor, dividend) {
    divisor != 0 && (dividend % divisor == 0)
}

let probeCount = 0;
let probeSideEffect = || {
    probeCount += 1;
    true
};

let div_ok = safeDivides(0, 10);
let or_ok = true || probeSideEffect.call();

print(`${div_ok}, ${or_ok}, probes=${probeCount}`); // false, true, probes=0
