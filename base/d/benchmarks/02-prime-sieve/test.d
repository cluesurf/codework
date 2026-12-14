import code;
import std.conv : to;
import std.stdio : writefln;

void main(string[] args) {
    long limit = 1_000_000;
    if (args.length > 1) {
        limit = to!long(args[1]);
    }

    auto res = sievePrimes(limit);
    writefln("%d %d %d", res.count, res.lastPrime, res.sum);
}
