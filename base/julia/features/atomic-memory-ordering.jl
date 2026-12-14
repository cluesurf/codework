mutable struct PublishedSlot
    payload::Int
    @atomic ready::Bool
end

function publish_and_read()::Int
    slot = PublishedSlot(0, false)
    producer = Threads.@spawn begin
        slot.payload = 42
        @atomic :release slot.ready = true
    end
    while !(@atomic :acquire slot.ready)
        yield()
    end
    wait(producer)
    return slot.payload
end

println("observed payload -> ", publish_and_read())
