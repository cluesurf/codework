function inspect_primes()::Tuple{Int, Int, Int}
    primes = [2, 3, 5, 7, 11]
    return (length(primes), first(primes), last(primes))
end

println("inspect_primes() -> ", inspect_primes())
