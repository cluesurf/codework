nextflow.enable.dsl = 2

workflow {
    def values = [10, 20, 30, 40]
    def slice = values.subList(0, 3).asImmutable()
    def total = slice.sum()
    values.add(50)
    println "sum=${total}, values=${values}"
}
