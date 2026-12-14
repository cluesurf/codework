import "array"

classifyTemp = (temp) => {
    tier = if temp >= 30 then "hot" else if temp >= 15 then "mild" else "cold"
    return tier
}

array.from(rows: [
    { temp: 32, tier: classifyTemp(temp: 32) },
    { temp: 20, tier: classifyTemp(temp: 20) },
    { temp: 5, tier: classifyTemp(temp: 5) },
]) |> yield(name: "tiers")
