def odd_squares(values):
    return {n: n * n for n in values if n % 2 == 1}


print(odd_squares([1, 2, 3, 4, 5]))
