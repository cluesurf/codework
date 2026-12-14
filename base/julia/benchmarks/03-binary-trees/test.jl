include(joinpath(@__DIR__, "code.jl"))

function main()
    requested = length(ARGS) >= 1 ? parse(Int, ARGS[1]) : 14
    stretch_depth, stretch_check, depth_rows, effective_max, long_check = solve_trees(requested)

    println("stretch tree of depth $stretch_depth\t check: $stretch_check")
    for (iterations, depth, total) in depth_rows
        println("$iterations\t trees of depth $depth\t check: $total")
    end
    println("long lived tree of depth $effective_max\t check: $long_check")
end

main()
