# Every FP definition is an immutable function; updates yield new values
Def base = ~10
Def next = + o [base, ~5]
Def inc = + o [id, ~1]
Def counterAfterTwo = inc o inc

next : <>
counterAfterTwo : 0
