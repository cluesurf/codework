function total_chars(words::Vector{String})::Int
    total = 0
    for word in words
        total += length(word)
    end
    return total
end

println(total_chars(["ant", "bear", "cat"]))
println(total_chars(String[]))
