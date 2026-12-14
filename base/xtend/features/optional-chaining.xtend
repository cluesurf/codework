import org.eclipse.xtend.lib.annotations.Data

@Data
class Profile {
    String city
}

@Data
class User {
    Profile profile
}

class OptionalChaining {
    def static String cityOf(User user) {
        user?.profile?.city ?: "unknown"
    }

    def static void main(String[] args) {
        val resident = new User(new Profile("Berkeley"))
        val guest = new User(null)
        println(cityOf(resident)) // Berkeley
        println(cityOf(guest))    // unknown
        println(cityOf(null))     // unknown
    }
}
