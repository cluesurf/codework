nextflow.enable.dsl = 2

def greet(name, punctuation = "!") {
    return "Hello, ${name}${punctuation}"
}

workflow {
    println greet("Ada")
    println greet("Ada", "?")
}
