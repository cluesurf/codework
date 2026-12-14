function classify_sign(number::Real)::String
    if number > 0
        return "positive"
    elseif number < 0
        return "negative"
    else
        return "zero"
    end
end

for sample in (5, -2, 0)
    println("classify_sign($sample) -> ", classify_sign(sample))
end
