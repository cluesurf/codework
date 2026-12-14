public class ArrayLiteralDemo {
    public static List<Integer> primeStats() {
        List<Integer> primes = new List<Integer>{ 2, 3, 5, 7, 11 };
        return new List<Integer>{ primes.size(), primes[0], primes[primes.size() - 1] };
    }
}
