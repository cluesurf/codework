extends Node

@export var health_route: String = "/health"

func health_check() -> String:
	return "ok"

func inspect_route_metadata() -> String:
	set_meta("route:health_check", health_route)
	for property in get_property_list():
		if property["name"] == "health_route" and (property["usage"] & PROPERTY_USAGE_EDITOR) != 0:
			return str(get_meta("route:health_check"))
	return ""
