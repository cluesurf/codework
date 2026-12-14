access(all) resource OwnedText {
    access(all) let content: String

    init(_ content: String) {
        self.content = content
    }
}

access(all) fun consume(_ text: @OwnedText): Int {
    let count = text.content.length
    destroy text
    return count
}

access(all) fun main(): Int {
    let ownedText <- create OwnedText("hello")
    let length = consume(<-ownedText)
    // Reading `ownedText` after moving with `<-` is rejected at compile time.
    return length
}
