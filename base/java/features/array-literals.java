public class ArrayLiterals {
    record ArraySummary(int length, int first, int last) {}

    static ArraySummary inspectPrimes() {
        int[] primes = {2, 3, 5, 7, 11};
        return new ArraySummary(primes.length, primes[0], primes[primes.length - 1]);
    }

    public static void main(String[] args) {
        ArraySummary summary = inspectPrimes();
        System.out.println("(" + summary.length() + ", " + summary.first() + ", " + summary.last() + ")");
    }
}
