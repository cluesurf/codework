nextflow.enable.dsl = 2

def add(a, b) {
    return a + b
}

workflow test_add {
    assert add(2, 3) == 5 : "Expected 5"
    println "add passed"
}

workflow {
    test_add()
}
