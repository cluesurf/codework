nextflow.enable.dsl = 2

def makeAdder(step) {
    return { value -> value + step }
}

workflow {
    def addFive = makeAdder(5)
    println addFive(7)
}
