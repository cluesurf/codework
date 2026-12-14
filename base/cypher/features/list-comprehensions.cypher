WITH range(1, 10) AS numbers
WITH [n IN numbers WHERE n % 2 = 0 | n * n] AS evenSquares
RETURN evenSquares, size(evenSquares) AS count;
