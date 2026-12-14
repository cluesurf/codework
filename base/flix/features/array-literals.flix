def inspectPrimes(): (Int32, Int32, Int32) =
    region rc {
        let primes = Array#{2, 3, 5, 7, 11} @ rc;
        let count = Array.length(primes);
        (count, Array.get(0, primes), Array.get(count - 1, primes))
    }

def main(): Unit \ IO =
    println(inspectPrimes())
