class ArrayLiterals {
    //@ ensures \result.length == 3 && \result[0] == 5 && \result[1] == 2 && \result[2] == 11;
    //@ pure
    static int[] inspectPrimes() {
        int[] primes = { 2, 3, 5, 7, 11 };
        return new int[] { primes.length, primes[0], primes[primes.length - 1] };
    }

    public static void main(String[] args) {
        int[] summary = inspectPrimes();
        System.out.println("(" + summary[0] + ", " + summary[1] + ", " + summary[2] + ")");
    }
}
