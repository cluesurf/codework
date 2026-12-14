function classify_temperature(temperature::Int)::String
    tier = temperature >= 30 ? "hot" : temperature >= 15 ? "mild" : "cold"
    return tier
end

for sample in (32, 20, 5)
    println("classify($sample) -> ", classify_temperature(sample))
end
