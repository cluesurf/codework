nextflow.enable.dsl = 2

// Nextflow compiles DSL2 scripts into portable JVM bytecode
workflow {
    println "Hello, Ada!"
    println "VM: ${System.getProperty('java.vm.name')}"
}
