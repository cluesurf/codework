nextflow.enable.dsl = 2

def clamp(value, low, high) {
    if (value < low) {
        return low
    } else if (value > high) {
        return high
    } else {
        return value
    }
}

workflow {
    println clamp(15, 0, 10)
}
