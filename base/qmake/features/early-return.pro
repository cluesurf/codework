defineTest(isEven) {
    val = $$1
    for(k, 0..$$val) {
        equals($$num_add($$k, $$k), $$val): return(true)
    }
    return(false)
}

defineReplace(first_even) {
    for(n, ARGS) {
        isEven($$n): return($$n)
    }
    return(-1)
}

message($$first_even(3, 7, 8, 12))
message($$first_even(1, 3, 5))
