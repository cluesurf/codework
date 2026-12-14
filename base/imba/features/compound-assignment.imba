let callCounter = 0

def bumpSlot counts, getIndex
	counts[getIndex()] += 5

const counts = [10, 20, 30]
bumpSlot(counts, do
	callCounter += 1
	1
)
console.log(counts[1], callCounter)
