nextflow.enable.dsl = 2

workflow {
    byte small = 127
    char port = 65535
    long counter = 1000000000000L
    println "small=${small} (${Byte.BYTES}B)"
    println "port=${(int) port} (${Character.BYTES}B)"
    println "counter=${counter} (${Long.BYTES}B)"
}
