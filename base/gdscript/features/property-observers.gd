extends RefCounted

class Thermostat extends RefCounted:
	var log: Array[String] = []
	var target_temp: int = 20:
		set(next_value):
			log.append("%d->%d" % [target_temp, next_value])
			target_temp = next_value

static func run() -> Array[String]:
	var thermostat := Thermostat.new()
	thermostat.target_temp = 22
	thermostat.target_temp = 19
	return thermostat.log
