public class ArrayLiterals {
    public static int[] summary() {
        int[] primes = { 2, 3, 5, 7, 11 };
        return new int[] { primes.length, primes[0], primes[primes.length - 1] };
    }
}
