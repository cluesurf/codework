evens_squared = [n * n for n = 1, 10 when n % 2 == 0]
-- Evaluates to {4, 16, 36, 64, 100}
print #evens_squared
print table.concat evens_squared, ", "
