package main

import "core:fmt"

Traffic_Light :: enum {
	Red,
	Yellow,
	Green,
}

next_light :: proc(light: Traffic_Light) -> Traffic_Light {
	switch light {
	case .Red:
		return .Green
	case .Green:
		return .Yellow
	case .Yellow:
		return .Red
	}
	unreachable()
}

main :: proc() {
	fmt.println(next_light(.Red), next_light(.Green), next_light(.Yellow))
}
