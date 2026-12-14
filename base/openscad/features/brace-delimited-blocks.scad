// Clamp a numeric value inside explicit curly-brace module scopes
module clamp(value, low, high) {
  if (value < low) {
    echo(low);
  } else if (value > high) {
    echo(high);
  } else {
    echo(value);
  }
}

clamp(15, 0, 10);  // ECHO: 10
clamp(-3, 0, 10);  // ECHO: 0
clamp(7, 0, 10);   // ECHO: 7
