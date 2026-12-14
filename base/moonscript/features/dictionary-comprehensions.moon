numbers = {1, 2, 3, 4, 5}
squares = {n, n * n for n in *numbers when n % 2 == 1}
-- Evaluates to {[1]: 1, [3]: 9, [5]: 25}
print squares[1], squares[3], squares[5]
