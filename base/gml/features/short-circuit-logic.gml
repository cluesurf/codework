var state = { probeCount: 0 };
var probeSideEffect = method(state, function() {
    probeCount += 1;
    return true;
});

function safeDivides(divisor, dividend) {
    return divisor != 0 && (dividend mod divisor == 0);
}

var div_ok = safeDivides(0, 10);
var or_ok = true || probeSideEffect();
