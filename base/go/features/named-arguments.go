package main

import "fmt"

type ConnectOptions struct {
	Host string
	Port int
	TLS  bool
}

func connect(options ConnectOptions) string {
	scheme := "http"
	if options.TLS {
		scheme = "https"
	}
	return fmt.Sprintf("%s://%s:%d", scheme, options.Host, options.Port)
}

func main() {
	fmt.Println(connect(ConnectOptions{TLS: true, Port: 443, Host: "example.com"}))
}
