nextflow.enable.dsl = 2

workflow {
    def semver = ~/^\d+\.\d+\.\d+$/
    println ("1.4.2" ==~ semver)
    println ("v1.4" ==~ semver)
}
