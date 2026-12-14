def parsePositive text
	const value = Number(text)
	if Number.isNaN(value) || value <= 0
		throw new Error("expected positive number")
	value

def safeParse text
	try
		parsePositive(text)
	catch err
		0

console.log(safeParse("-4"), safeParse("12"))
