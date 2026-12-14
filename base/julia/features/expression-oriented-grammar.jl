function parity(number::Int)::String
    label = if iseven(number)
        "even"
    else
        "odd"
    end
    return label
end

println("parity(4) -> ", parity(4))
println("parity(7) -> ", parity(7))
