package main

import "core:fmt"

connect :: proc(host: string, port: int, tls: bool) -> string {
	scheme := "https" if tls else "http"
	return fmt.tprintf("%s://%s:%d", scheme, host, port)
}

main :: proc() {
	url := connect(tls = true, port = 443, host = "example.com")
	fmt.println(url)
}
