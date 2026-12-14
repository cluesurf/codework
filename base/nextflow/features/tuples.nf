nextflow.enable.dsl = 2

workflow {
    def entry = tuple("Ada", 1843)
    def name = entry[0]
    def year = entry[1]
    println "${name} (${year})"
}
