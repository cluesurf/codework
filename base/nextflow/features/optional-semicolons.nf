nextflow.enable.dsl = 2

def sumPair(a, b) {
    def left = a + 1
    def right = b + 1
    return left + right
}

workflow {
    println sumPair(10, 20)
}
