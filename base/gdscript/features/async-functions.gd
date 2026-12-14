extends Node

func fetch_greeting(name: String) -> String:
	await get_tree().process_frame
	return "Hello, %s!" % name

func run() -> String:
	var message: String = await fetch_greeting("Ada")
	return message
