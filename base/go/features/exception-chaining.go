package main

import (
	"errors"
	"fmt"
	"strconv"
)

type ConfigError struct{ Cause error }

func (e *ConfigError) Error() string { return "invalid config port: " + e.Cause.Error() }
func (e *ConfigError) Unwrap() error { return e.Cause }

func loadConfigPort(text string) (int, error) {
	port, err := strconv.Atoi(text)
	if err != nil {
		return 0, &ConfigError{Cause: err}
	}
	return port, nil
}

func main() {
	fmt.Println(loadConfigPort("8080"))
	_, err := loadConfigPort("abc")
	var numberError *strconv.NumError
	fmt.Println(err, errors.As(err, &numberError))
}
