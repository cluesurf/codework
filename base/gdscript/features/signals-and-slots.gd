extends RefCounted

class Player extends RefCounted:
	signal health_changed(new_health: int)

	func update_health(next_health: int) -> void:
		health_changed.emit(next_health)

static func emit_health_update(health: int) -> String:
	var player := Player.new()
	var observed: Array[String] = []
	var on_health_changed := func(new_health: int) -> void:
		observed.append("health=%d" % new_health)
	player.health_changed.connect(on_health_changed)
	player.update_health(health)
	return observed[0]
