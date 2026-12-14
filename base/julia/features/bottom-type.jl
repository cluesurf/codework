function fail(message::String)::Union{}
    error(message)
end

function require_positive(number::Int)::Int
    return number > 0 ? number : fail("number must be positive")
end

println("require_positive(8) -> ", require_positive(8))
println("Union{} <: Int -> ", Union{} <: Int)

try
    require_positive(-1)
catch error
    println("diverged -> ", error.msg)
end
