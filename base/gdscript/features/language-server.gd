# Godot embeds an official GDScript Language Server (default TCP port 6005).
# Hovering `greet` reports `(name: String) -> String` and resolves definition.
extends RefCounted

static func greet(name: String) -> String:
	return "Hello, %s!" % name

static func run() -> String:
	return greet("Ada")
