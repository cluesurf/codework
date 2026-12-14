struct Profile {
    let city: String
}

struct User {
    let profile: Profile?
}

func cityOf(_ user: User) -> String {
    user.profile?.city ?? "unknown"
}

print(cityOf(User(profile: Profile(city: "Berkeley"))))
print(cityOf(User(profile: nil)))
