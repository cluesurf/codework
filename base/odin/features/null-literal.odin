package main

import "core:fmt"

display_name :: proc(nickname: Maybe(string)) -> string {
	return nickname.? or_else "guest"
}

main :: proc() {
	nickname: Maybe(string) = nil
	fmt.println(display_name(nickname))
	fmt.println(display_name("Ada"))
}
