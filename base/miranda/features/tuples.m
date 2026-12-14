|| Heterogeneous fixed-arity tuples pack mixed types without a named type
pioneer :: ([char], num)
pioneer = ("Ada", 1843)

name :: [char]
name = fst pioneer

year :: num
year = snd pioneer
