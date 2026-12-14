nextflow.enable.dsl = 2

def applyTwice(fn, value) {
    return fn(fn(value))
}

workflow {
    println applyTwice({ x -> x + 3 }, 4)
}
