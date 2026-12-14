function read_unchecked(items::Vector{Int}, index::Int)::Int
    GC.@preserve items begin
        return unsafe_load(pointer(items), index)
    end
end

items = [10, 20, 30]
println("unchecked index 3 -> ", read_unchecked(items, 3))

try
    items[5]
catch error
    println("safe access out of bounds -> ", typeof(error))
end
