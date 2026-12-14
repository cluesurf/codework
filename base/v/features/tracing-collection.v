struct ChainNode {
	value string
mut:
	next &ChainNode = unsafe { nil }
}

fn create_orphan_cycle() {
	mut orphan_a := &ChainNode{ value: 'a' }
	mut orphan_b := &ChainNode{ value: 'b' }
	orphan_a.next = orphan_b
	orphan_b.next = orphan_a
}

fn main() {
	tail := &ChainNode{ value: 'tail' }
	middle := &ChainNode{ value: 'middle', next: tail }
	head := &ChainNode{ value: 'head', next: middle }
	create_orphan_cycle()
	gc_collect()
	println(head.next.next.value)
}
