func grade(_ score: Int) -> String {
    switch score {
    case 90...100: "A"
    case 80...89: "B"
    case 0...79: "C"
    default: "invalid"
    }
}

print(grade(95), grade(80), grade(65))
