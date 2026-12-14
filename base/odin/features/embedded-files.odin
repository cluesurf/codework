package main

import "core:fmt"
import "core:strings"

VERSION_TEXT :: #load("version.txt", string)

embedded_version_text :: proc() -> string {
	return strings.trim_space(VERSION_TEXT)
}

main :: proc() {
	version := embedded_version_text()
	fmt.println(version, "bytes:", len(version))
}
