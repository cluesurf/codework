import kotlin.properties.ReadWriteProperty
import kotlin.reflect.KProperty

class Trimmed : ReadWriteProperty<Any?, String> {
    private var stored = ""
    override fun getValue(thisRef: Any?, property: KProperty<*>): String = stored
    override fun setValue(thisRef: Any?, property: KProperty<*>, value: String) {
        stored = value.trim()
    }
}

class User {
    var username: String by Trimmed()
}

fun main() {
    val user = User()
    user.username = "  ada  "
    println(user.username)
}
