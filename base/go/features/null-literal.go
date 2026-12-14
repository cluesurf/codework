package main

import "fmt"

func displayName(nickname *string) string {
	if nickname == nil {
		return "guest"
	}
	return *nickname
}

func main() {
	var nickname *string = nil
	fmt.Println(displayName(nickname))
	name := "Ada"
	fmt.Println(displayName(&name))
	empty := ""
	fmt.Printf("%q\n", displayName(&empty))
}
