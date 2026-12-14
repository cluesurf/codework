package main

import "core:fmt"
import "core:thread"

Sum_Task :: struct {
	values: []int,
	result: int,
}

sum_worker :: proc(t: ^thread.Thread) {
	task := cast(^Sum_Task)t.data
	total := 0
	for value in task.values {
		total += value
	}
	task.result = total
}

threaded_sum :: proc(left, right: []int) -> int {
	tasks := [2]Sum_Task{{values = left}, {values = right}}
	threads := [2]^thread.Thread{
		thread.create(sum_worker),
		thread.create(sum_worker),
	}
	for t, i in threads {
		t.data = &tasks[i]
		thread.start(t)
	}
	for t in threads {
		thread.join(t)
		thread.destroy(t)
	}
	return tasks[0].result + tasks[1].result
}

main :: proc() {
	left := [3]int{1, 2, 3}
	right := [3]int{4, 5, 6}
	fmt.println(threaded_sum(left[:], right[:]))
}
