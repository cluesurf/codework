main() {
    let isReady: Bool = true
    let hasError: Bool = false
    let canProceed = isReady && !hasError
    let blocked = !isReady || hasError
    let comparison = false || (3 > 5)
    // if (1) {} // compile error: condition must be Bool, not Int64
    println("canProceed=${canProceed}, blocked=${blocked}, comparison=${comparison}")
}
