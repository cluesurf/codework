extends SceneTree

func _init() -> void:
	var base_dir: String = get_script().resource_path.get_base_dir()
	var code_script := load(base_dir.path_join("code.gd"))
	var args: PackedStringArray = OS.get_cmdline_user_args()
	var iterations: int = 1
	var index: int = 0
	while index < args.size():
		if args[index] == "--iterations" and index + 1 < args.size():
			iterations = maxi(1, int(args[index + 1]))
			index += 2
		else:
			index += 1
	var result: String = ""
	for _i in range(iterations):
		result = code_script.greet()
	print(result)
	quit(0)
