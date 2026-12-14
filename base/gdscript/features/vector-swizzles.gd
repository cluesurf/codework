extends RefCounted

# Godot exposes per-lane vector/color components in GDScript (multi-letter
# GLSL swizzles like color.bgr and color.xy are supported inside .gdshader).
static func reorder_and_update() -> Array:
	var color := Vector4(1.0, 0.5, 0.25, 1.0)
	var swapped := Vector3(color.z, color.y, color.x)
	var replacement := Vector2(0.0, 1.0)
	color.x = replacement.x
	color.y = replacement.y
	return [swapped, color]
