sealed class Payment {
  const Payment();
}

final class Cash extends Payment {
  final int amount;
  const Cash(this.amount);
}

final class Card extends Payment {
  final int amount;
  final String lastFour;
  const Card(this.amount, this.lastFour);
}

int fee(Payment payment) => switch (payment) {
      Cash() => 0,
      Card(:final amount) => (amount * 3) ~/ 100,
    };

void main() {
  print(fee(const Cash(100)));
  print(fee(const Card(100, '4242')));
  // Extending Payment outside this library is a compile-time error.
}
