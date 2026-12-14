func classify(_ temp: Int) -> String {
    let tier = if temp >= 30 {
        "hot"
    } else if temp >= 15 {
        "mild"
    } else {
        "cold"
    }
    return tier
}

print(classify(32))
print(classify(20))
print(classify(5))
