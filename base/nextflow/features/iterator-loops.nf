nextflow.enable.dsl = 2

workflow {
    def words = ["ant", "bear", "cat"]
    def total = 0
    for (word in words) {
        total += word.length()
    }
    println total
}
