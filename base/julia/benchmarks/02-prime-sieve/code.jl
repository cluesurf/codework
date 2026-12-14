function solve_sieve(limit::Int)::Tuple{Int, Int, Int64}
    if limit < 2
        return (0, 0, Int64(0))
    end

    is_prime = trues(limit)
    is_prime[1] = false
    root = isqrt(limit)

    @inbounds for p in 2:root
        if is_prime[p]
            for m in (p * p):p:limit
                is_prime[m] = false
            end
        end
    end

    count = 0
    last_prime = 0
    total = Int64(0)
    @inbounds for i in 2:limit
        if is_prime[i]
            count += 1
            last_prime = i
            total += Int64(i)
        end
    end

    return (count, last_prime, total)
end
