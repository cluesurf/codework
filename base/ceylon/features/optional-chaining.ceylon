class Profile(shared String? city) {}
class User(shared Profile? profile) {}

String cityOf(User? user) => user?.profile?.city else "unknown";

shared void run() {
    print(cityOf(User(Profile("Berkeley"))));
    print(cityOf(User(null)));
    print(cityOf(null));
}
