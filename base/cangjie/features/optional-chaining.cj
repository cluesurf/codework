class Profile {
    public Profile(public let city: String) {}
}

class User {
    public User(public let profile: ?Profile) {}
}

func cityOf(user: User): String {
    return user.profile?.city ?? "unknown"
}

main() {
    let berkeleyUser = User(Some(Profile("Berkeley")))
    let emptyUser = User(None)
    println(cityOf(berkeleyUser))
    println(cityOf(emptyUser))
}
