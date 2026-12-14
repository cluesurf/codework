class Profile {
  var _city : String as readonly City

  construct(city : String) {
    _city = city
  }
}

class User {
  var _profile : Profile as readonly Profile

  construct(profile : Profile) {
    _profile = profile
  }
}

function cityOf(user : User) : String {
  return user?.Profile?.City ?: "unknown"
}

print(cityOf(new User(new Profile("Berkeley"))))
print(cityOf(new User(null)))
