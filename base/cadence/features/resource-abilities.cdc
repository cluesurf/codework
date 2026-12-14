access(all) resource Coin {
    access(all) let amount: UInt64

    init(_ amount: UInt64) {
        self.amount = amount
    }
}

// Resources cannot be copied or silently dropped; mergeCoins consumes both inputs.
access(all) fun mergeCoins(_ first: @Coin, _ second: @Coin): @Coin {
    let combined = first.amount + second.amount
    destroy first
    destroy second
    return <- create Coin(combined)
}

access(all) fun main(): UInt64 {
    let merged <- mergeCoins(<- create Coin(10), <- create Coin(25))
    let value = merged.amount
    destroy merged
    return value
}
