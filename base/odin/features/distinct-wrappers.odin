package main

import "core:fmt"

Celsius :: distinct f64
Fahrenheit :: distinct f64

is_boiling :: proc(temp: Celsius) -> bool {
	return temp >= 100.0
}

main :: proc() {
	water := Celsius(100.0)
	room := Fahrenheit(72.0)
	_ = room // Passing room or f64(100.0) to is_boiling is a compile-time type error.
	fmt.println(is_boiling(water))
}
