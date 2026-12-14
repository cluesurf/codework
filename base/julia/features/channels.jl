function round_trip_channel()::Int
    channel = Channel{Int}(1)
    @async put!(channel, 21)
    received = take!(channel)
    return received * 2
end

println("channel round-trip -> ", round_trip_channel())
