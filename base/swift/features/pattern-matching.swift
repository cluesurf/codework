func classifyScore(_ score: Int) -> String {
    switch score {
    case 100:
        return "perfect"
    case 80...99:
        return "strong"
    case 60...79:
        return "passing"
    default:
        return "retry"
    }
}

for score in [100, 88, 65, 42] {
    print("\(score) -> \(classifyScore(score))")
}
