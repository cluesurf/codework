nextflow.enable.dsl = 2
import groovyx.gpars.dataflow.DataflowVariable

workflow {
    def result = new DataflowVariable()
    def reader = Thread.start {
        println result.val + 1
    }
    result << 41
    reader.join()
}
