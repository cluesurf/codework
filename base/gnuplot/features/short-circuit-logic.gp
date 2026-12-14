probeCount = 0
probeSideEffect(x) = (probeCount = probeCount + 1, 1)
safeDivides(d, n) = (d != 0) && ((n % d) == 0)

r1 = safeDivides(0, 10)
r2 = (1 == 1) || probeSideEffect(0)
print sprintf("safe=%d skipped=%d probeCount=%d", r1, r2, probeCount)
