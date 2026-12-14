# Godot compiles .gd scripts to GDScript VM bytecode (.gdc in exported PCKs)
# and executes them on the Godot VM: godot --headless --script hello.gd
extends SceneTree

func _init() -> void:
	print("Hello, Ada!")
	quit(0)
