global probeCount;
probeCount = 0;

function hit = probeSideEffect()
  global probeCount;
  probeCount += 1;
  hit = true;
endfunction

function ok = safeDivides(divisor, dividend)
  ok = (divisor ~= 0) && (mod(dividend, divisor) == 0);
endfunction

a = safeDivides(0, 10);
b = true || probeSideEffect();
printf("a=%d b=%d probeCount=%d\n", a, b, probeCount);
