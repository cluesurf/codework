extends SceneTree

func _init() -> void:
	var base_dir: String = get_script().resource_path.get_base_dir()
	var code_script := load(base_dir.path_join("code.gd"))
	var raw_args: PackedStringArray = OS.get_cmdline_user_args()
	var positional: Array[String] = []
	var iterations: int = 1
	var index: int = 0
	while index < raw_args.size():
		if raw_args[index] == "--iterations" and index + 1 < raw_args.size():
			iterations = maxi(1, int(raw_args[index + 1]))
			index += 2
		else:
			positional.append(raw_args[index])
			index += 1

	var limit: int = int(positional[0]) if positional.size() > 0 else 1000000
	var result: Array = [0, 0, 0]
	for _i in range(iterations):
		result = code_script.sieve_primes(limit)
	print("%d %d %d" % [result[0], result[1], result[2]])
	quit(0)
