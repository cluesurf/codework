import std.conv : to;
import std.stdio : writefln, writeln;

void main(string[] args) {
    long limit = 1_000_000;
    if (args.length > 1) {
        limit = to!long(args[1]);
    }

    if (limit < 2) {
        writeln("0 0 0");
        return;
    }

    size_t n = cast(size_t) limit;
    ubyte[] isPrime = new ubyte[n + 1];
    isPrime[] = 1;
    isPrime[0] = 0;
    isPrime[1] = 0;

    for (size_t p = 2; p * p <= n; p++) {
        if (isPrime[p] != 0) {
            for (size_t m = p * p; m <= n; m += p) {
                isPrime[m] = 0;
            }
        }
    }

    ulong count = 0;
    ulong lastPrime = 0;
    ulong sum = 0;

    for (size_t i = 2; i <= n; i++) {
        if (isPrime[i] != 0) {
            count++;
            lastPrime = cast(ulong) i;
            sum += cast(ulong) i;
        }
    }

    writefln("%d %d %d", count, lastPrime, sum);
}
