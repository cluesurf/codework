shared sealed abstract class Payment() of Cash | Card {}
shared class Cash(shared Integer amount) extends Payment() {}
shared class Card(shared Integer amount, shared String lastFour) extends Payment() {}

shared Integer fee(Payment payment)
        => switch (payment)
           case (is Cash) 0
           case (is Card) (payment.amount * 3) / 100;

shared void run() {
    print(fee(Cash(100)));
    print(fee(Card(100, "4242")));
}
