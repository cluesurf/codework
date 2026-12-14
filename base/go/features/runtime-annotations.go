package main

import (
	"fmt"
	"reflect"
)

type Handlers struct {
	HealthCheck func() string `route:"/health"`
}

func routePath(target any, fieldName string) string {
	field, ok := reflect.TypeOf(target).FieldByName(fieldName)
	if !ok {
		return ""
	}
	return field.Tag.Get("route")
}

func main() {
	handlers := Handlers{HealthCheck: func() string { return "ok" }}
	fmt.Println(routePath(handlers, "HealthCheck"))
}
