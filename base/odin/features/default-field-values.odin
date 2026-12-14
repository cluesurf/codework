package main

import "core:fmt"

Server_Options :: struct {
	host: string,
	port: int,
	tls:  bool,
}

// Odin structs default to zero values; non-zero field defaults use a default-argument constructor.
make_server_options :: proc(
	host := "localhost",
	port := 8080,
	tls := false,
) -> Server_Options {
	return Server_Options{host = host, port = port, tls = tls}
}

main :: proc() {
	options := make_server_options(port = 9000)
	fmt.println(options)
}
