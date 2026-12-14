var probeCount: Int64 = 0

func safeDivides(divisor: Int64, dividend: Int64): Bool {
    return divisor != 0 && (dividend % divisor == 0)
}

func probeSideEffect(): Bool {
    probeCount += 1
    return true
}

main() {
    let divided = safeDivides(0, 10)
    let skipped = true || probeSideEffect()
    println("divided=${divided}, skipped=${skipped}, probeCount=${probeCount}")
}
