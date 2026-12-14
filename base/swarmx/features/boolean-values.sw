module booleans

test "strict boolean logic rejects integers" {
    let isReady: bool = true
    let hasError: bool = false
    assert isReady and not hasError
    assert not (not isReady or hasError)
    // if 1 { } // compile error: condition must be bool, not int
}
