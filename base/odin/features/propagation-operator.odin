package main

import "core:fmt"
import "core:strconv"

Port_Error :: enum {
	None,
	Invalid_Port,
}

parse_port :: proc(raw: string) -> (int, Port_Error) {
	value, ok := strconv.parse_int(raw)
	if !ok || value < 0 || value > 65535 {
		return 0, .Invalid_Port
	}
	return value, .None
}

sum_ports :: proc(first_raw, second_raw: string) -> (total: int, err: Port_Error) {
	first := parse_port(first_raw) or_return
	second := parse_port(second_raw) or_return
	return first + second, .None
}

main :: proc() {
	fmt.println(sum_ports("8000", "80"))
	fmt.println(sum_ports("bad", "80"))
}
