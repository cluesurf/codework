access(all) fun displayName(_ nickname: String?): String {
    if let name = nickname {
        return name
    }
    return "guest"
}

access(all) fun main(): [String] {
    let nickname: String? = nil
    let known: String? = "Ada"
    return [displayName(nickname), displayName(known)]
}
