# Insert (/+) reduces each matrix row and then folds all row sums
Def rowSums = @(/+)
Def totalSum = (/+) o rowSums

[rowSums, totalSum] : <<1, 2, 3>, <4, 5, 6>>
