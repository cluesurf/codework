access(all) struct Money {
    access(all) let amount: UFix64

    init(_ amount: UFix64) {
        pre {
            amount <= 1000.00: "amount exceeds 1000.00 range"
        }
        self.amount = amount
    }

    access(all) view fun add(_ other: Money): Money {
        return Money(self.amount + other.amount)
    }

    access(all) view fun scale(_ factor: UFix64): Money {
        return Money(self.amount * factor)
    }
}

access(all) fun main(): [UFix64] {
    let total = Money(12.50).add(Money(3.75))
    let doubled = Money(10.00).scale(2.00)
    return [total.amount, doubled.amount]
}
