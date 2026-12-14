# All FP functions are referentially transparent with zero side effects
Def square = * o [id, id]
Def squareSum = + o [square o 1, square o 2]

squareSum : <3, 4>
squareSum : <3, 4>
