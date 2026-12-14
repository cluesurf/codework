# Export a Godot project to WebAssembly (.wasm) via the Web export preset:
# godot --headless --export-release "Web" build/index.html
extends RefCounted

static func add(a: int, b: int) -> int:
	return a + b

static func run() -> int:
	return add(20, 22)
