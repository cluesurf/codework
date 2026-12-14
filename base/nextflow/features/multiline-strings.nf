nextflow.enable.dsl = 2

workflow {
    def address = """\
Line 1
Line 2"""
    println address
    println address.readLines().size()
}
