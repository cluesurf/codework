applyTwice : forall a, e. ((a) ->{e} a, a) ->{e} a
applyTwice(f, value) = f(f(value))

result = applyTwice(fn(x) -> x + 3, 4)
