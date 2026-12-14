|| Higher-order functions accept and invoke function arguments directly
apply_twice :: (* -> *) -> * -> *
apply_twice fn value = fn (fn value)

result :: num
result = apply_twice (+ 3) 4
