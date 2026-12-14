let nickname: String? = nil

func displayName(_ nickname: String?) -> String {
    if let nickname {
        return nickname
    }
    return "guest"
}

print(displayName(nickname))
print(displayName("Ada"))
print(displayName("").isEmpty)
