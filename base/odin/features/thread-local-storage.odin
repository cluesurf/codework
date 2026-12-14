package main

import "core:fmt"
import "core:thread"

@(thread_local)
tls_counter: int

Worker_Job :: struct {
	steps:  int,
	result: int,
}

increment_worker :: proc(t: ^thread.Thread) {
	job := cast(^Worker_Job)t.data
	for _ in 0 ..< job.steps {
		tls_counter += 1
	}
	job.result = tls_counter
}

main :: proc() {
	jobs := [2]Worker_Job{{steps = 3}, {steps = 7}}
	threads := [2]^thread.Thread{
		thread.create(increment_worker),
		thread.create(increment_worker),
	}
	for t, i in threads {
		t.data = &jobs[i]
		thread.start(t)
	}
	for t in threads {
		thread.join(t)
		thread.destroy(t)
	}
	fmt.println(jobs[0].result, jobs[1].result, tls_counter)
}
