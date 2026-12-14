access(all) struct ScoreStatus {
    access(all) let status: String

    // Cadence verifies every control-flow path assigns `self.status` before init ends;
    // omitting the else branch fails definite-assignment checking at compile time.
    init(_ score: Int) {
        if score >= 50 {
            self.status = "high"
        } else {
            self.status = "low"
        }
    }
}

access(all) fun main(): [String] {
    return [ScoreStatus(72).status, ScoreStatus(30).status]
}
