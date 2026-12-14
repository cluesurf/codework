// Sieve of Eratosthenes in Salesforce Apex
public with sharing class CodeworkPrimeSieve {
    public class SieveResult {
        public Long primeCount;
        public Long lastPrime;
        public Long primeSum;

        public SieveResult(Long primeCount, Long lastPrime, Long primeSum) {
            this.primeCount = primeCount;
            this.lastPrime = lastPrime;
            this.primeSum = primeSum;
        }
    }

    public static SieveResult sievePrimes(Integer limitValue) {
        if (limitValue < 2) {
            return new SieveResult(0L, 0L, 0L);
        }

        List<Boolean> isPrime = new List<Boolean>(limitValue + 1);
        isPrime[0] = false;
        isPrime[1] = false;
        for (Integer i = 2; i <= limitValue; i++) {
            isPrime[i] = true;
        }

        for (Integer p = 2; (Long) p * (Long) p <= (Long) limitValue; p++) {
            if (isPrime[p]) {
                for (Integer m = p * p; m <= limitValue; m += p) {
                    isPrime[m] = false;
                }
            }
        }

        Long count = 0L;
        Long lastPrime = 0L;
        Long total = 0L;
        for (Integer n = 2; n <= limitValue; n++) {
            if (isPrime[n]) {
                count++;
                lastPrime = n;
                total += n;
            }
        }

        return new SieveResult(count, lastPrime, total);
    }
}
