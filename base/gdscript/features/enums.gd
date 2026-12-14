extends RefCounted

enum TrafficLight {
	RED,
	YELLOW,
	GREEN,
}

static func next_light(light: TrafficLight) -> TrafficLight:
	match light:
		TrafficLight.RED:
			return TrafficLight.GREEN
		TrafficLight.GREEN:
			return TrafficLight.YELLOW
		TrafficLight.YELLOW:
			return TrafficLight.RED
	return TrafficLight.RED

static func run() -> Array[TrafficLight]:
	return [
		next_light(TrafficLight.RED),
		next_light(TrafficLight.GREEN),
		next_light(TrafficLight.YELLOW),
	]
