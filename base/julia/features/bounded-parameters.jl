const Ordered = Union{Real, AbstractString}

struct Token end

function largest(first::T, second::T)::T where {T <: Ordered}
    return first >= second ? first : second
end

println("largest(7, 12) -> ", largest(7, 12))
println("largest(\"apple\", \"pear\") -> ", largest("apple", "pear"))

try
    largest(Token(), Token())
catch error
    println("Token rejected -> ", typeof(error))
end
