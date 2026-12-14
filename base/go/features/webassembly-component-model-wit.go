package main

import "fmt"

// Bind WIT record/interface with wit-bindgen-go and compile via tinygo -target=wasip2.
type Person struct {
	Name string
	Age  uint32
}

func greet(person Person) string {
	return fmt.Sprintf("Hello, %s (%d)", person.Name, person.Age)
}

func main() {
	fmt.Println(greet(Person{Name: "Ada", Age: 36}))
}
