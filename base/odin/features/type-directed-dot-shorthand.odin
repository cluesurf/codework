package main

import "core:fmt"

Status :: enum {
	ready,
	pending,
	failed,
}

describe :: proc(status: Status) -> string {
	switch status {
	case .ready:
		return "ready"
	case .pending:
		return "pending"
	case .failed:
		return "failed"
	}
	unreachable()
}

main :: proc() {
	fmt.println(describe(.ready))
}
