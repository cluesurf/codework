sealed interface Payment
data class Cash(val amount: Int) : Payment
data class Card(val amount: Int, val lastFour: String) : Payment

fun fee(payment: Payment): Int = when (payment) {
    is Cash -> 0
    is Card -> (payment.amount * 3) / 100
}

// External modules cannot declare new subtypes of Payment.
println(fee(Cash(100)))
println(fee(Card(100, "4242")))
