nextflow.enable.dsl = 2

// Nextflow Language Server reports hover types and go-to-definition
String greet(String name) {
    return "Hello, ${name}!"
}

workflow {
    println greet("Ada")
}
