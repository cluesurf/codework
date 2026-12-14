async def fetchGreeting name
	const greeting = await Promise.resolve("Hello, {name}!")
	greeting

fetchGreeting("Ada").then(do(msg) console.log(msg))
