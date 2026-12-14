|| Infinite lists evaluate lazily on demand as streams
naturals :: [num]
naturals = [1..]

first_four_evens :: [num]
first_four_evens = take 4 [n | n <- naturals; n mod 2 = 0]
