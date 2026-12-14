import java.util.List

class ArrayLiterals {
    def static List<Integer> inspectPrimes() {
        val int[] primes = #[2, 3, 5, 7, 11]
        #[primes.length, primes.get(0), primes.get(primes.length - 1)]
    }

    def static void main(String[] args) {
        println(inspectPrimes()) // [5, 2, 11]
    }
}
