function fibonacci()
    return Channel{Int}() do channel
        current, next_value = 0, 1
        while true
            put!(channel, current)
            current, next_value = next_value, current + next_value
        end
    end
end

first_six = collect(Iterators.take(fibonacci(), 6))
println(first_six)
