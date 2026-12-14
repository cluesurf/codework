function word_frequency(raw::Vector{UInt8}, top_n::Int)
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
    return (entries[1:limit], total, length(counts))
end
