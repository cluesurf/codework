// Official `flow cadence lint` flags unused bindings and redundant boolean
// comparisons such as `flag == true` with exact file and line diagnostics.
access(all) fun evaluateFlag(_ flag: Bool): Int {
    let unusedTemp = 5
    if flag == true {
        return 1
    }
    return 0
}

access(all) fun main(): Int {
    return evaluateFlag(true)
}
