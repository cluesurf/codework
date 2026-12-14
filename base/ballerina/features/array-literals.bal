import ballerina/io;

function inspectPrimes() returns [int, int, int] {
    int[] primes = [2, 3, 5, 7, 11];
    return [primes.length(), primes[0], primes[primes.length() - 1]];
}

public function main() {
    io:println(inspectPrimes());
}
