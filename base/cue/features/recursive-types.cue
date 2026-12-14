// Definitions can reference themselves recursively to model linked algebraic structures.
#IntList: {
	tag: "empty"
	sum: 0
} | {
	tag:  "cons"
	head: int
	tail: #IntList
	sum:  head + tail.sum
}

sample: #IntList & {
	tag:  "cons"
	head: 1
	tail: {
		tag:  "cons"
		head: 2
		tail: {
			tag:  "cons"
			head: 3
			tail: {tag: "empty"}
		}
	}
}

totalSum: sample.sum                      // 6
emptySum: (#IntList & {tag: "empty"}).sum // 0
