nextflow.enable.dsl = 2

workflow {
    def addOne = { x -> x + 1 }
    def square = { x -> x * x }
    def ops = [addOne, square]
    def result = ops.inject(3) { acc, fn -> fn(acc) }
    println result
}
