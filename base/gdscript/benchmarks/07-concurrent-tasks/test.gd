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

	if positional.size() < 3:
		push_error("Expected <base_url> <jobs_file> <concurrency>")
		quit(1)
		return

	var base_url: String = positional[0]
	var jobs_text: String = FileAccess.get_file_as_string(positional[1])
	var concurrency: int = maxi(1, int(positional[2]))
	var jobs: Array = []
	for raw_line in jobs_text.split("\n"):
		var line: String = raw_line.strip_edges()
		if line.is_empty() or line.begins_with("#"):
			continue
		var parts: PackedStringArray = line.split(" ", false)
		if parts.size() >= 2:
			jobs.append([parts[0], int(parts[1])])

	var lines := PackedStringArray()
	for _i in range(iterations):
		lines = code_script.run_jobs(base_url, jobs, concurrency)
	for line in lines:
		print(line)
	quit(0)
