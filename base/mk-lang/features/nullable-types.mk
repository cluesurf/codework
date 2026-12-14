FindNick(id: int): ?str {
    if id == 1 {
        return some("ada")
    }
    return none
}

NickLength(id: int): int {
    if nick := FindNick(id) {
        return nick.Len()
    }
    return 0
}

export Main(sys: &System): WriteError!void {
    a := NickLength(1)
    b := NickLength(9)
    try sys.Print("{a} {b}\n", (a, b))
}
