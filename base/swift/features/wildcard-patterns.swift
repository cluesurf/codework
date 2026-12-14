func middle<A, B, C>(_ triple: (A, B, C)) -> B {
    let (_, y, _) = triple
    return y
}

print(middle((1, 42, 9)))
print(middle(("a", "b", "c")))
