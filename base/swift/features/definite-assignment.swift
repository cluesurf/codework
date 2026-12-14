func classifyScore(_ score: Int) -> String {
    let status: String
    if score >= 50 {
        status = "high"
    } else {
        status = "low"
    }
    // Omitting the else branch triggers a compile-time definite-assignment error.
    return status
}

print(classifyScore(72), classifyScore(30))
