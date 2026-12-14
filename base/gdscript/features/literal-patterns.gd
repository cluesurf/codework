extends RefCounted

static func http_label(code: int) -> String:
	match code:
		200:
			return "ok"
		404:
			return "not_found"
		500:
			return "server_error"
		_:
			return "other"

static func run() -> Array[String]:
	return [http_label(200), http_label(404), http_label(418)]
