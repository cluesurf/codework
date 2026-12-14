package main

import "fmt"

type Celsius float64
type Fahrenheit float64

func isBoiling(temperature Celsius) bool {
	return temperature >= 100.0
}

func main() {
	boiling := Celsius(100.0)
	raw := 100.0
	fahrenheit := Fahrenheit(100.0)
	fmt.Println(isBoiling(boiling))
	// isBoiling(raw) and isBoiling(fahrenheit) are compile-time type errors.
	_, _ = raw, fahrenheit
}
