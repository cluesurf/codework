nextflow.enable.dsl = 2

workflow {
    def base = 10
    def addBase = { x -> x + base }
    def caller = {
        def base = 100
        return addBase(5)
    }
    println caller()
}
