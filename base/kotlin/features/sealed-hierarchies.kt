sealed interface Payment {
    data class Cash(val amount: Int) : Payment
    data class Card(val amount: Int, val lastFour: String) : Payment
}

fun fee(payment: Payment): Int = when (payment) {
    is Payment.Cash -> 0
    is Payment.Card -> payment.amount * 3 / 100
}

fun main() {
    println(fee(Payment.Cash(100)))
    println(fee(Payment.Card(100, "4242")))
}
