// Point-free definitions compose block diagrams without naming input parameters.
square = _ <: *;

// Square every parallel channel and sum-merge (:>) into one scalar output
sumOfSquares(n) = par(i, n, square) :> _;

// (1, 2, 3, 4) -> 1 + 4 + 9 + 16 = 30
// (3, 4)       -> 9 + 16 = 25
process = ((1, 2, 3, 4) : sumOfSquares(4)), ((3, 4) : sumOfSquares(2));
