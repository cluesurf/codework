Scalar divisor / 0 /, dividend / 10 /, probeCount / 0 /;
Scalar safeDivides / 0 /, shortOr / 1 /;

if(divisor <> 0,
   safeDivides = (mod(dividend, divisor) = 0);
);
if(not shortOr,
   probeCount = probeCount + 1;
);
Display safeDivides, shortOr, probeCount;
