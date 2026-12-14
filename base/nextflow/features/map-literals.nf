nextflow.enable.dsl = 2

workflow {
    def ports = [http: 80, https: 443, ssh: 22]
    println ports["https"]
}
