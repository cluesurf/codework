# Maple integers automatically grow to arbitrary precision without 64-bit overflow.
power_val := 2^100:
fact_val := factorial(30):

print(power_val); # 1267650600228229401496703205376
print(fact_val);  # 265252859812191058636308480000000
