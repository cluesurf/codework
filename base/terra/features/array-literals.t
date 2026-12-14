terra primeSummary() : {int, int, int}
    var primes = array(2, 3, 5, 7, 11)
    var len = [int](sizeof(primes) / sizeof(int))
    return len, primes[0], primes[len - 1]
end

print(primeSummary())
