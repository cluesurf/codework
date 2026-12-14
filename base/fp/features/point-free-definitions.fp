# Point-free pipeline squares each element and sums without naming input
Def square = * o [id, id]
Def sumOfSquares = (/+) o (@square)

sumOfSquares : <1, 2, 3, 4>
