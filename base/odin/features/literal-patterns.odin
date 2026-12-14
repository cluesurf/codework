package main

import "core:fmt"

http_label :: proc(code: int) -> string {
	switch code {
	case 200:
		return "ok"
	case 404:
		return "not_found"
	case 500:
		return "server_error"
	case:
		return "other"
	}
}

main :: proc() {
	fmt.println(http_label(200), http_label(404), http_label(418))
}
