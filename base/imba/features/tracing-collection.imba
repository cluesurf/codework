def createOrphanCycle
	const orphanA = {name: "A", link: null}
	const orphanB = {name: "B", link: orphanA}
	orphanA.link = orphanB
	# Both drop out of scope and are reclaimed by tracing GC

const tail = {name: "tail", next: null}
const middle = {name: "middle", next: tail}
const head = {name: "head", next: middle}
createOrphanCycle()
console.log(head.name, head.next.name, head.next.next.name)
