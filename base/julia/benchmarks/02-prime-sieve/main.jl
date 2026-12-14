function main()
    limit = length(ARGS) >= 1 ? parse(Int, ARGS[1]) : 1000000
    if limit < 2
        println("0 0 0")
        return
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

    println("$count $last_prime $total")
end

main()
