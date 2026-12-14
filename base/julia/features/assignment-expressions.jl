function count_long_words(words::Vector{String})::Int
    count = 0
    for word in words
        if (word_length = length(word)) > 3
            count += 1
        end
    end
    return count
end

println(count_long_words(["cat", "apple", "dog", "banana"]))
println(count_long_words(["a", "to", "be"]))
