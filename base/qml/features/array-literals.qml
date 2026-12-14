import QtQuick

QtObject {
    function inspectPrimes(): var {
        const primes = [2, 3, 5, 7, 11]
        return [primes.length, primes[0], primes[primes.length - 1]]
    }

    readonly property var summary: inspectPrimes() // [5, 2, 11]
}
