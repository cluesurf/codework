fn classify(temperature: Int) -> String:
    var tier = "hot" if temperature >= 30 else ("mild" if temperature >= 15 else "cold")
    return tier


fn main():
    print(classify(32))
    print(classify(20))
    print(classify(5))
