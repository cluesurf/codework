import std.stdio : writeln;
import std.typecons : Tuple, tuple;

Tuple!(size_t, int, int) inspectPrimes() {
    int[] primes = [2, 3, 5, 7, 11];
    return tuple(primes.length, primes[0], primes[$ - 1]);
}

void main() {
    auto summary = inspectPrimes();
    writeln(summary[0], " ", summary[1], " ", summary[2]);
}
