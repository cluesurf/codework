nextflow.enable.dsl = 2

long sum_step(int n) {
    long total = 0L
    for (int i = 1; i <= n; i++) {
        total += i
    }
    return total
}

workflow {
    long total = 0L
    for (int i = 0; i < 200; i++) {
        total = sum_step(100000)
    }
    println total
}
