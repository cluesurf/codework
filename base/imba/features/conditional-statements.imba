def record_sign n, log
	if n > 0
		log.push("pos")
	elif n == 0
		log.push("zero")
	else
		log.push("neg")

const log = []
record_sign(4, log)
record_sign(0, log)
record_sign(-2, log)
console.log(log)
