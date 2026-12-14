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

	if positional.size() < 1:
		push_error("Missing input file path")
		quit(1)
		return

	var input_path: String = positional[0]
	var top_n: int = int(positional[1]) if positional.size() > 1 else 10
	var raw: PackedByteArray = FileAccess.get_file_as_bytes(input_path)
	var lines := PackedStringArray()
	for _i in range(iterations):
		lines = code_script.count_words(raw, top_n)
	for line in lines:
		print(line)
	quit(0)
