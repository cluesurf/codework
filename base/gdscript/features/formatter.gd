# Format deterministically with gdtoolkit: gdformat greet.gd
extends RefCounted

static func greet(name: String) -> String:
	return "Hello, %s!" % name

static func run() -> String:
	return greet("Ada")
