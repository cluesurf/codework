function parse_positive(text::String)::Int
    value = parse(Int, text)
    if value <= 0
        throw(DomainError(value, "value must be positive"))
    end
    return value
end

function safe_positive(text::String)::Int
    try
        return parse_positive(text)
    catch
        return 0
    end
end

println("safe_positive(\"12\") -> ", safe_positive("12"))
println("safe_positive(\"-4\") -> ", safe_positive("-4"))
