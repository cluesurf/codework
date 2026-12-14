public class ArrayLiterals {
    public static def inspectPrimes(): Rail[Long] {
        val primes = [2, 3, 5, 7, 11];
        return [primes.size, primes(0), primes(primes.size - 1)];
    }

    public static def main(args: Rail[String]) {
        val summary = inspectPrimes();
        Console.OUT.println("(" + summary(0) + ", " + summary(1) + ", " + summary(2) + ")");
    }
}
