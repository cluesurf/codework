access(all) contract ScoreStore {
    // Contract fields persist in on-chain account storage.
    access(all) var scores: [Int]

    init() {
        self.scores = [10, 20]
    }

    // Mutates a temporary memory copy while leaving on-chain `self.scores` untouched.
    access(all) view fun previewCopy(_ bonus: Int): Int {
        var scoresCopy = self.scores
        scoresCopy[0] = 50 + bonus
        return scoresCopy[0]
    }

    // Mutates persistent on-chain storage directly.
    access(all) fun updatePersistent() {
        self.scores[0] = 99
    }
}
