# Compose square after increment using the infix o combinator
Def increment = + o [id, ~1]
Def square = * o [id, id]
Def incThenSquare = square o increment

incThenSquare : 4
