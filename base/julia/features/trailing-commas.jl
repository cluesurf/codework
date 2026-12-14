colors = [
    "red",
    "green",
    "blue",
]

function join_two(
    first::AbstractString,
    second::AbstractString,
)::String
    return first * "-" * second
end

println("length(colors) -> ", length(colors))
println(join_two("red", "blue",))
