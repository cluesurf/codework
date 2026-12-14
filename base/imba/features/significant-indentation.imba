def classifySign n
	if n > 0
		"positive"
	elif n == 0
		"zero"
	else
		"negative"

console.log(classifySign(5), classifySign(0), classifySign(-2))
