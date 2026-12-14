package main

import "core:fmt"
import "core:strconv"

shadow_demo :: proc() -> int {
	value := "42"
	result := 0
	{
		parsed, _ := strconv.parse_int(value)
		value := parsed
		{
			doubled := value * 2
			value := doubled
			result = value
		}
	}
	return result
}

main :: proc() {
	fmt.println(shadow_demo())
}
