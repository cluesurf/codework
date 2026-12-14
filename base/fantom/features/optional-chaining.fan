class Profile {
  Str? city
  new make(Str? city := null) { this.city = city }
}

class User {
  Profile? profile
  new make(Profile? profile := null) { this.profile = profile }
}

class OptionalChaining {
  static Str cityOf(User? user) {
    return user?.profile?.city ?: "unknown"
  }

  static Void main() {
    echo(cityOf(User(Profile("Berkeley"))))
    echo(cityOf(User()))
  }
}
