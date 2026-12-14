nextflow.enable.dsl = 2

workflow {
    def greeting = "Hello, \"world\"\n"
    println greeting.endsWith('\n')
    println greeting.length()
}
