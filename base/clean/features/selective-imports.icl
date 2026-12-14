module Main

from stats import min, max

// Only min and max are in scope; calling abs (-3) is an unbound-name error
Start :: (Int, Int)
Start = (min 3 7, max 3 7)
