package main

import "core:fmt"

permissions :: proc(role: string) -> [dynamic]string {
	perms: [dynamic]string
	switch role {
	case "admin":
		append(&perms, "delete")
		fallthrough
	case "editor":
		append(&perms, "write")
		fallthrough
	case "viewer":
		append(&perms, "read")
	}
	return perms
}

main :: proc() {
	admin_perms := permissions("admin")
	defer delete(admin_perms)
	viewer_perms := permissions("viewer")
	defer delete(viewer_perms)
	fmt.println(admin_perms, viewer_perms)
}
