final class Thermostat {
    var log: [String] = []
    var targetTemp: Int = 20 {
        didSet {
            log.append("\(oldValue)->\(targetTemp)")
        }
    }
}

let thermostat = Thermostat()
thermostat.targetTemp = 22
thermostat.targetTemp = 19
print(thermostat.log)
