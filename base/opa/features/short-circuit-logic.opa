probeCount = Mutable.make(0);

function bool probeSideEffect() {
  probeCount.set(probeCount.get() + 1);
  true
}

function bool safeDivides(int divisor, int dividend) {
  divisor != 0 && (mod(dividend, divisor) == 0)
}

dividesZero = safeDivides(0, 10);
shorted = true || probeSideEffect();

println("safe={dividesZero}, shorted={shorted}, probes={probeCount.get()}");
