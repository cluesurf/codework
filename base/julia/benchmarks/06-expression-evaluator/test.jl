using Printf

include(joinpath(@__DIR__, "code.jl"))

function main()
    if length(ARGS) < 1
        println(stderr, "Usage: test.jl <input_file>")
        exit(1)
    end

    io = IOBuffer()
    for raw in eachline(ARGS[1])
        line = strip(raw)
        if isempty(line) || startswith(line, "#")
            continue
        end
        try
            val = evaluate_line(line)
            normalized = abs(val) < 1e-12 ? 0.0 : val
            @printf(io, "ok %.6f\n", normalized)
        catch err
            if err isa EvalError
                println(io, "error ", err.code)
            else
                println(io, "error syntax_error")
            end
        end
    end
    print(stdout, String(take!(io)))
end

main()
