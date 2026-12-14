function display_name(nickname::Union{String, Nothing})::String
    return isnothing(nickname) ? "guest" : nickname
end

nickname::Union{String, Nothing} = nothing
println(display_name(nickname))
println(display_name("Ada"))
