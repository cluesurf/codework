nextflow.enable.dsl = 2

workflow {
    def primes = [2, 3, 5, 7, 11]
    println tuple(primes.size(), primes[0], primes[-1])
}
