def runWithCleanup shouldFail, log
	try
		log.push("open")
		if shouldFail
			throw new Error("boom")
	finally
		log.push("closed")

const okLog = []
runWithCleanup(false, okLog)
const failLog = []
try
	runWithCleanup(true, failLog)
catch err
	null
console.log(okLog, failLog)
