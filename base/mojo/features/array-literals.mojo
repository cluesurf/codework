from std.collections import List


fn inspect_primes() -> Tuple[Int, Int, Int]:
    var primes: List[Int] = [2, 3, 5, 7, 11]
    return (len(primes), primes[0], primes[len(primes) - 1])


fn main():
    var count, first, last = inspect_primes()
    print(count, first, last)
