struct IndexTracker {
mut:
	call_counter int
}

fn bump_slot(mut counts []int, get_index fn () int) {
	counts[get_index()] += 5
}

fn main() {
	mut counts := [10, 20]
	mut tracker := &IndexTracker{}
	bump_slot(mut counts, fn [mut tracker] () int {
		tracker.call_counter++
		return 1
	})
	println('${counts} calls=${tracker.call_counter}')
}
