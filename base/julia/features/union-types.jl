function format_id(identifier::Union{Int, String})::String
    if identifier isa Int
        return "#$(identifier)"
    else
        return "@$(identifier)"
    end
end

println(format_id(42))
println(format_id("ada"))
