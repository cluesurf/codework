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

	if positional.size() < 4:
		push_error("Expected <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
		quit(1)
		return

	var input_path: String = positional[0]
	var output_path: String = positional[1]
	var out_w: int = int(positional[2])
	var out_h: int = int(positional[3])
	var raw: PackedByteArray = FileAccess.get_file_as_bytes(input_path)
	var result: Dictionary = {}
	for _i in range(iterations):
		result = code_script.process_image(raw, out_w, out_h)

	var out_file := FileAccess.open(output_path, FileAccess.WRITE)
	out_file.store_buffer(result["pgm"])
	out_file.close()

	print("dimensions %dx%d min %d max %d mean %.4f sum %d" % [
		out_w,
		out_h,
		result["min"],
		result["max"],
		result["mean"],
		result["sum"],
	])
	quit(0)
