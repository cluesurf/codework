squareSum : (Int, Int) ->{} Int
squareSum(a, b) = a * a + b * b

-- Empty effect row {} statically rejects Console, Fs, or State calls inside squareSum
result = squareSum(3, 4)
