package main

import (
	"errors"
	"fmt"
	"strconv"
)

var errInvalidDigit = errors.New("invalid digit")

func parseDigit(raw string) (int, error) {
	if value, err := strconv.Atoi(raw); err == nil { return value, nil }
	return 0, fmt.Errorf("parseDigit: %w", errInvalidDigit)
}

func loadPort(raw string) (int, error) {
	value, err := parseDigit(raw)
	if err != nil {
		return 0, fmt.Errorf("loadPort: parsePort: %w", err)
	}
	return value, nil
}

func main() { fmt.Println(loadPort("8")); fmt.Println(loadPort("x")) }
