func consumeBuffer(_ text: consuming String) -> Int {
    text.count
}

func transferOwnership() -> Int {
    let ownedText = "hello"
    return consumeBuffer(consume ownedText)
    // print(ownedText) fails compilation: 'ownedText' used after consume
}

print(transferOwnership())
