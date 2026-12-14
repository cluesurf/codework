func secondValue<A, B>(_ pair: (A, B)) -> B {
    let (_, second) = pair
    return second
}

print(secondValue((10, 42)))
print(secondValue(("skip", "keep")))
