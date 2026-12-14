package main

import "core:fmt"

platform_sep :: proc() -> string {
	when ODIN_OS == .Windows {
		return "\\"
	} else {
		return "/"
	}
}

main :: proc() {
	fmt.println(platform_sep())
}
