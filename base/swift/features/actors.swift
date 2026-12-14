actor Counter {
    enum Message {
        case increment
        case getCount
    }

    private var count = 0

    func send(_ message: Message) -> Int {
        switch message {
        case .increment:
            count += 1
            return count
        case .getCount:
            return count
        }
    }
}
