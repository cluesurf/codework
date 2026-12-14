nextflow.enable.dsl = 2

def record_sign(n, log) {
    if (n > 0) {
        log << "pos"
    } else if (n == 0) {
        log << "zero"
    } else {
        log << "neg"
    }
}

workflow {
    def log = []
    record_sign(5, log)
    record_sign(0, log)
    record_sign(-2, log)
    println log
}
