nextflow.enable.dsl = 2

def connect(Map args) {
    def scheme = args.tls ? "https" : "http"
    return "${scheme}://${args.host}:${args.port}"
}

workflow {
    println connect(tls: true, port: 443, host: "example.com")
}
