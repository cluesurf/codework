WITH range(2, 10, 2) AS evens
WITH evens, reduce(acc = 0, n IN evens | acc + n) AS total
RETURN evens, total;
