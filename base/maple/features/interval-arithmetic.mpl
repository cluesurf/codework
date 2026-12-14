# evalr evaluates closed INTERVAL bounds with directed outward rounding.
a := INTERVAL(1.0 .. 2.0):
b := INTERVAL(3.0 .. 4.0):

sum_bounds := evalr(a + b):
prod_bounds := evalr(a * b):
diff_bounds := evalr(a * b - a):

print(sum_bounds);  # INTERVAL(4.0 .. 6.0)
print(prod_bounds); # INTERVAL(3.0 .. 8.0)
print(diff_bounds); # INTERVAL(1.0 .. 7.0)
