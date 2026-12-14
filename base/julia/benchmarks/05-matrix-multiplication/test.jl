using Printf

include(joinpath(@__DIR__, "code.jl"))

function main()
    if length(ARGS) < 1
        println(stderr, "Usage: test.jl <input_file>")
        exit(1)
    end

    n, trace, total, c00, cmid, clast = solve_matrix(read(ARGS[1], String))

    println("size $n")
    @printf("trace %.6f\n", trace)
    @printf("sum %.6f\n", total)
    @printf("corners %.6f %.6f %.6f\n", c00, cmid, clast)
end

main()
