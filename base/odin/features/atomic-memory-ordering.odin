package main

import "core:fmt"
import "core:sync"
import "core:thread"

Shared_State :: struct {
	payload: int,
	ready:   bool,
}

producer_worker :: proc(t: ^thread.Thread) {
	state := cast(^Shared_State)t.data
	state.payload = 42
	sync.atomic_store_explicit(&state.ready, true, .Release)
}

main :: proc() {
	state: Shared_State
	producer := thread.create(producer_worker)
	producer.data = &state
	thread.start(producer)

	for !sync.atomic_load_explicit(&state.ready, .Acquire) {
		sync.cpu_relax()
	}
	observed := state.payload

	thread.join(producer)
	thread.destroy(producer)
	fmt.println("payload:", observed)
}
