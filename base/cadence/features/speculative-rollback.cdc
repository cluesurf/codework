access(all) contract SpeculativeCounter {
    access(all) var total: Int

    init() {
        self.total = 10
    }

    // Any revert/assert failure rolls back all contract state writes made in the transaction.
    access(all) fun speculativeUpdate(shouldCommit: Bool): Int {
        self.total += 5
        assert(shouldCommit, message: "guard failed; transaction state reverts")
        return self.total
    }
}
