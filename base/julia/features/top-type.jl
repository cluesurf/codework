function describe_any(value::Any)::String
    if value isa Int
        return string(value)
    elseif value isa AbstractString
        return String(value)
    elseif value isa Bool
        return value ? "true" : "false"
    else
        return string(value)
    end
end

for sample in Any[42, "ok", true]
    println(describe_any(sample))
end
