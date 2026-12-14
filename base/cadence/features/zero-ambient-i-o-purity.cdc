// Cadence exposes no ambient filesystem, socket, or wall-clock I/O primitives.
access(all) view fun trimSpaces(_ text: String): String {
    let space: Character = " "
    var start = 0
    var end = text.length
    while start < end && text[start] == space {
        start += 1
    }
    while end > start && text[end - 1] == space {
        end -= 1
    }
    return text.slice(from: start, upTo: end)
}

access(all) view fun normalizeName(_ s: String): String {
    return trimSpaces(s).toLower()
}

access(all) fun main(): String {
    return normalizeName(" Ada ")
}
