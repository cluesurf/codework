# Discovered and executed natively with zero external runner: kcl test
add = lambda a: int, b: int -> int {
    a + b
}

test_adds_integers = lambda {
    assert add(2, 3) == 5
}

assert add(2, 3) == 5
