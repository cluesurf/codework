enum TrafficLight {
	red
	yellow
	green
}

fn next_light(light TrafficLight) TrafficLight {
	// Exhaustive enum match with no else branch; omitting a variant fails to compile.
	return match light {
		.red { .green }
		.green { .yellow }
		.yellow { .red }
	}
}

fn main() {
	println(next_light(.red))
	println(next_light(.green))
	println(next_light(.yellow))
}
