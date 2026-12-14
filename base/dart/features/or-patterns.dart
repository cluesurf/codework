bool isWeekend(String day) => switch (day) {
      'Sat' || 'Sun' => true,
      _ => false,
    };

void main() {
  print(isWeekend('Sat'));
  print(isWeekend('Sun'));
  print(isWeekend('Mon'));
}
