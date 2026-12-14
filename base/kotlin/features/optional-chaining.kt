data class Profile(val city: String?)
data class User(val profile: Profile?)

fun cityOf(user: User?): String =
    user?.profile?.city ?: "unknown"

fun main() {
    println(cityOf(User(Profile("Berkeley"))))
    println(cityOf(User(null)))
}
