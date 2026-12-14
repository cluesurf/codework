sealed interface PaymentKind {
    data object Card : PaymentKind
    data object Cash : PaymentKind
}

fun describePayment(kind: PaymentKind): String = when (kind) {
    PaymentKind.Card -> "card"
    PaymentKind.Cash -> "cash"
}

fun main() {
    println(describePayment(PaymentKind.Card))
    println(describePayment(PaymentKind.Cash))
}
