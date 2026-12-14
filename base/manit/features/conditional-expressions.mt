fn classify_temperature(temp: int) -> str {
    let tier = if temp >= 30 {
        "hot"
    } else if temp >= 15 {
        "mild"
    } else {
        "cold"
    };
    return tier;
}
