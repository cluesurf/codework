func findNick(id: Int64): ?String {
    if (id == 1) {
        return Some("ada")
    }
    return None
}

func nickLength(id: Int64): Int64 {
    match (findNick(id)) {
        case Some(nick) => nick.size
        case None => 0
    }
}

main() {
    println(nickLength(1))
    println(nickLength(9))
}
