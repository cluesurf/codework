|| List comprehensions use semicolons to separate generators and filters
even_squares :: [num]
even_squares = [x * x | x <- [1..10]; x mod 2 = 0]
