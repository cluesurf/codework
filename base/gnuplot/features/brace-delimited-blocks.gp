low = 0
high = 10
do for [item in "-5 5 25"] {
    val = real(item)
    if (val < low) {
        clamped = low
    } else if (val > high) {
        clamped = high
    } else {
        clamped = val
    }
    print clamped
}
