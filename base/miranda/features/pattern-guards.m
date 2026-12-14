|| Guard predicates refine structural tuple patterns in order
compare_pair :: (num, num) -> [char]
compare_pair (x, y)
  = "equal",   if x = y
  = "greater", if x > y
  = "less",    otherwise

outcomes :: [[char]]
outcomes = map compare_pair [(3, 3), (5, 2), (1, 4)]
