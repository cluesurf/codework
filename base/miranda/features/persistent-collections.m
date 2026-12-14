|| Immutable lists preserve earlier versions via structural sharing
base :: [num]
base = [1, 2, 3]

next :: [num]
next = base ++ [4]

both :: ([num], [num])
both = (base, next)
