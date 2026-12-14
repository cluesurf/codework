func safeDivides(_ divisor: Int, _ dividend: Int) -> Bool {
    divisor != 0 && (dividend % divisor == 0)
}

func runDemo() -> (Bool, Bool, Int) {
    var probeCount = 0
    func probeSideEffect() -> Bool {
        probeCount += 1
        return true
    }

    let divides = safeDivides(0, 10)
    let skipped = true || probeSideEffect()
    return (divides, skipped, probeCount)
}

let (divides, skipped, probeCount) = runDemo()
print(divides, skipped, probeCount)
