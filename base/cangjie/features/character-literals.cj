func codePoint(ch: Rune): UInt32 {
    return UInt32(ch)
}

main() {
    let letter: Rune = r'A'
    let omega: Rune = r'Ω'
    println(codePoint(letter))
    println(codePoint(omega))
}
