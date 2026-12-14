func classifyScore(score: Int64): String {
    match (score) {
        case 100 => "perfect"
        case s where s >= 80 && s <= 99 => "strong"
        case s where s >= 60 && s <= 79 => "passing"
        case _ => "retry"
    }
}

main() {
    println(classifyScore(100))
    println(classifyScore(88))
    println(classifyScore(65))
    println(classifyScore(42))
}
