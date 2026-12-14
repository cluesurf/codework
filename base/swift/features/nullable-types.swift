func findNick(_ id: Int) -> String? {
    id == 1 ? "ada" : nil
}

func nickLength(_ id: Int) -> Int {
    if let nick = findNick(id) {
        return nick.count
    }
    return 0
}

print(nickLength(1))
print(nickLength(9))
