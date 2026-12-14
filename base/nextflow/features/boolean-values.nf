nextflow.enable.dsl = 2

workflow {
    boolean isReady = true
    boolean hasError = false
    println (isReady && !hasError)
    println (!isReady || hasError)
    println (1 instanceof Boolean)
}
