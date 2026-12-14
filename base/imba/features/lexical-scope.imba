const base = 10

def addBase x
	x + base

def caller
	const base = 100
	addBase(5)

console.log(caller())
