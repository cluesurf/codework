package main

import (
	"errors"
	"fmt"
	"strconv"
)

func checkPrivileged(port int) (int, error) {
	if port < 1024 {
		return 0, errors.New("privileged port")
	}
	return port, nil
}

func openPort(raw string) (int, error) {
	port, err := strconv.Atoi(raw)
	if err != nil {
		return 0, err
	}
	return checkPrivileged(port)
}

func main() { fmt.Println(openPort("8080")); fmt.Println(openPort("80")) }
