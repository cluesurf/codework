|| Functions are ordinary values that can be stored in lists and applied
add_one :: num -> num
add_one x = x + 1

square :: num -> num
square x = x * x

ops :: [num -> num]
ops = [add_one, square]

apply_all :: [num -> num] -> num -> num
apply_all [] x = x
apply_all (f:fs) x = apply_all fs (f x)

result :: num
result = apply_all ops 3
