# Units[Standard] tracks physical dimensions and rejects incompatible unit sums.
with(Units[Standard]):

distance := 100.0 * Unit(m):
duration := 10.0 * Unit(s):
speed := distance / duration:
print(speed); # 10.0 * Unit(m/s)

try
    bad_sum := 5.0 * Unit(m) + 2.0 * Unit(s);
catch:
    print("unit mismatch: Meter vs Second");
end try:
