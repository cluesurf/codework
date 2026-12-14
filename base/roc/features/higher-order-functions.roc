module [apply_twice]

apply_twice : (a -> a), a -> a
apply_twice = |transform, value|
    transform(transform(value))

expect apply_twice(|x| x + 3, 4) == 10
expect apply_twice(|x| x * 2, 3) == 12
