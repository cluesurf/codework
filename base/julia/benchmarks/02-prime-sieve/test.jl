include(joinpath(@__DIR__, "code.jl"))

function main()
    limit = length(ARGS) >= 1 ? parse(Int, ARGS[1]) : 1000000
    count, last_prime, total = solve_sieve(limit)
    println("$count $last_prime $total")
end

main()
