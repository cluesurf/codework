nextflow.enable.dsl = 2

// Return twice the provided number
def doubleValue(n) {
    return n * 2 // multiply n by 2
}

workflow {
    println doubleValue(21)
}
