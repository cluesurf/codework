nextflow.enable.dsl = 2

process CHARGE {
    cache true
    input: val orderId
    output: tuple val(orderId), val("charged")
    exec: println "Charged ${orderId}"
}

process SHIP {
    cache true
    input: tuple val(orderId), val(status)
    output: val("${status}->shipped")
    exec: println "Shipped ${orderId}"
}

workflow {
    // Re-running with `nextflow run main.nf -resume` reuses cached CHARGE
    Channel.of("ord-42") | CHARGE | SHIP | view
}
