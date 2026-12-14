from std.sys import argv
from std.memory import UnsafePointer


fn main() raises:
    var args = argv()
    var limit = 1_000_000
    if len(args) > 1:
        limit = atol(args[1])
    if limit < 0:
        limit = 0

    if limit < 2:
        print("0 0 0")
        return

    var size = limit + 1
    var is_prime = UnsafePointer[UInt8].alloc(size)
    for i in range(size):
        is_prime[i] = 1
    is_prime[0] = 0
    is_prime[1] = 0

    var p = 2
    while p * p <= limit:
        if is_prime[p] != 0:
            var m = p * p
            while m <= limit:
                is_prime[m] = 0
                m += p
        p += 1

    var count: UInt64 = 0
    var last_prime: UInt64 = 0
    var total: UInt64 = 0
    for n in range(2, size):
        if is_prime[n] != 0:
            var val = UInt64(n)
            count += 1
            last_prime = val
            total += val

    is_prime.free()
    print(String(count) + " " + String(last_prime) + " " + String(total))
