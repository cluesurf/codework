function main()
    if length(ARGS) < 1
        println(stderr, "Usage: main.jl <input_file> [top_n]")
        exit(1)
    end

    file_path = ARGS[1]
    top_n = length(ARGS) >= 2 ? max(0, parse(Int, ARGS[2])) : 10

    raw = read(file_path)
    counts = Dict{String, Int}()
    total = 0
    buf = UInt8[]

    @inbounds for b in raw
        if 0x41 <= b <= 0x5a
            push!(buf, b + 0x20)
        elseif 0x61 <= b <= 0x7a
            push!(buf, b)
        elseif !isempty(buf)
            word = String(copy(buf))
            counts[word] = get(counts, word, 0) + 1
            total += 1
            empty!(buf)
        end
    end

    if !isempty(buf)
        word = String(copy(buf))
        counts[word] = get(counts, word, 0) + 1
        total += 1
    end

    entries = collect(counts)
    sort!(entries, by = kv -> (-kv[2], kv[1]))

    limit = min(top_n, length(entries))
    io = IOBuffer()
    for i in 1:limit
        println(io, entries[i][1], " ", entries[i][2])
    end
    println(io, "total ", total, " unique ", length(counts))
    print(stdout, String(take!(io)))
end

main()
