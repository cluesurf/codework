from std.sys import argv
from code import sieve_primes


fn main() raises:
    var args = argv()
    var limit = 1_000_000
    if len(args) > 1:
        limit = atol(args[1])
    if limit < 0:
        limit = 0

    var res = sieve_primes(limit)
    print(String(res[0]) + " " + String(res[1]) + " " + String(res[2]))
