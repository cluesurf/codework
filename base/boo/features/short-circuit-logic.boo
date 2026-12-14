class ShortCircuitDemo:
    public static probeCount as int = 0

    static def safeDivides(divisor as int, dividend as int) as bool:
        return divisor != 0 and (dividend % divisor == 0)

    static def probeSideEffect() as bool:
        probeCount += 1
        return true

divides = ShortCircuitDemo.safeDivides(0, 10)
skipped = true or ShortCircuitDemo.probeSideEffect()

print("divides=$(divides)")                         # false
print("skipped=$(skipped)")                         # true
print("probeCount=$(ShortCircuitDemo.probeCount)")  # 0
