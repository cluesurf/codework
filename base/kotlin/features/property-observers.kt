import kotlin.properties.Delegates

class Thermostat {
    val log = mutableListOf<String>()

    var targetTemp: Int by Delegates.observable(20) { _, oldValue, newValue ->
        log.add("$oldValue->$newValue")
    }
}

fun main() {
    val thermostat = Thermostat()
    thermostat.targetTemp = 22
    thermostat.targetTemp = 19
    println(thermostat.log)
}
