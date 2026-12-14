access(all) struct Profile {
    access(all) let city: String
    init(_ city: String) {
        self.city = city
    }
}

access(all) struct User {
    access(all) let profile: Profile?
    init(_ profile: Profile?) {
        self.profile = profile
    }
}

access(all) fun cityOf(_ user: User?): String {
    return user?.profile?.city ?? "unknown"
}

access(all) fun main(): [String] {
    let withCity = User(Profile("Berkeley"))
    let emptyUser = User(nil)
    return [cityOf(withCity), cityOf(emptyUser)]
}
