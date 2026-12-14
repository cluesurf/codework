type
  Celsius = distinct float
  Fahrenheit = distinct float

proc isBoiling(temp: Celsius): bool =
  float(temp) >= 100.0

echo isBoiling(Celsius(100.0))
# isBoiling(100.0) and isBoiling(Fahrenheit(100.0)) fail at compile time.
