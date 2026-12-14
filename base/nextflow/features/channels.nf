nextflow.enable.dsl = 2

process PRODUCE {
    output: val n
    exec: n = 21
}

workflow {
    PRODUCE()
        .map { value -> value * 2 }
        .view
}
