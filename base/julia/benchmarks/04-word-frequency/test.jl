include(joinpath(@__DIR__, "code.jl"))

function main()
    if length(ARGS) < 1
        println(stderr, "Usage: test.jl <input_file> [top_n]")
        exit(1)
    end

    file_path = ARGS[1]
    top_n = length(ARGS) >= 2 ? max(0, parse(Int, ARGS[2])) : 10

    raw = read(file_path)
    top_entries, total, unique_count = word_frequency(raw, top_n)

    io = IOBuffer()
    for (word, count) in top_entries
        println(io, word, " ", count)
    end
    println(io, "total ", total, " unique ", unique_count)
    print(stdout, String(take!(io)))
end

main()
