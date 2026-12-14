nextflow.enable.dsl = 2

workflow {
    def slot = 10
    def sum = slot + 5
    slot = "ten"
    def len = slot.length()
    println [sum, len]
}
