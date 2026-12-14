extends RefCounted

static func host_run_script(snippet: String) -> int:
	var script := GDScript.new()
	script.source_code = "extends RefCounted\nfunc evaluate() -> int:\n\t" + snippet + "\n"
	var status: Error = script.reload()
	assert(status == OK)
	var instance: RefCounted = script.new()
	return int(instance.call("evaluate"))

static func run() -> int:
	return host_run_script("return 6 * 7")
