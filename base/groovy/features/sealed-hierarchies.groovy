// Groovy 4 sealed hierarchy restricting direct subtypes to permitted classes.
sealed interface Payment permits Cash, Card {}

final class Cash implements Payment {
    final int amount
    Cash(int amount) { this.amount = amount }
}

final class Card implements Payment {
    final int amount
    final String lastFour
    Card(int amount, String lastFour) {
        this.amount = amount
        this.lastFour = lastFour
    }
}

int fee(Payment payment) {
    switch (payment) {
        case Cash: return 0
        case Card: return (payment.amount * 3).intdiv(100) as int
    }
}

assert fee(new Cash(100)) == 0
assert fee(new Card(100, '4242')) == 3
println([fee(new Cash(100)), fee(new Card(100, '4242'))])
