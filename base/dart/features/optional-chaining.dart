class Profile {
  final String? city;
  const Profile({this.city});
}

class User {
  final Profile? profile;
  const User({this.profile});
}

String cityOf(User? user) => user?.profile?.city ?? 'unknown';

void main() {
  print(cityOf(const User(profile: Profile(city: 'Berkeley'))));
  print(cityOf(const User()));
}
