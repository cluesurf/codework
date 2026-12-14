// Anonymous Apex harness invoking deployed CodeworkPrimeSieve (code.cls)
Integer limitValue = 100000;
Integer iterations = 1;
CodeworkPrimeSieve.SieveResult result = null;
for (Integer i = 0; i < iterations; i++) {
    result = CodeworkPrimeSieve.sievePrimes(limitValue);
}
System.debug(LoggingLevel.INFO, result.primeCount + ' ' + result.lastPrime + ' ' + result.primeSum);
