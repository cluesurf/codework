nextflow.enable.dsl = 2

workflow {
    final int port = 8080
    final int nextPort = port + 1
    // Reassigning `port = 9090` is rejected at compile time
    println [port, nextPort]
}
