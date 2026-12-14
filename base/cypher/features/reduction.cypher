WITH [[1, 2, 3], [4, 5, 6]] AS matrix
WITH [row IN matrix | reduce(acc = 0, x IN row | acc + x)] AS rowSums
WITH rowSums, reduce(total = 0, s IN rowSums | total + s) AS grandTotal
RETURN rowSums, grandTotal;
