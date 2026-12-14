package main

import "core:fmt"
import "core:strconv"

Port_Error :: enum {
	None,
	Invalid_Port,
	Privileged_Port,
}

parse_port :: proc(raw: string) -> (port: int, err: Port_Error) {
	value, ok := strconv.parse_int(raw)
	if !ok || value < 0 || value > 65535 {
		return 0, .Invalid_Port
	}
	return value, .None
}

check_privileged :: proc(port: int) -> (checked: int, err: Port_Error) {
	if port < 1024 {
		return 0, .Privileged_Port
	}
	return port, .None
}

open_port :: proc(raw: string) -> (port: int, err: Port_Error) {
	parsed := parse_port(raw) or_return
	return check_privileged(parsed)
}

main :: proc() {
	fmt.println(open_port("8080"))
	fmt.println(open_port("80"))
}
