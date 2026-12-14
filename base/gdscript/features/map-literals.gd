extends RefCounted

static func lookup_port(service: String) -> int:
	var ports: Dictionary = {"http": 80, "https": 443, "ssh": 22}
	return int(ports[service])

static func run() -> Array[int]:
	return [lookup_port("https"), lookup_port("ssh")]
