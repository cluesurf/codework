class_name PlayerNode
extends Node

@export_range(0.0, 20.0, 0.5) var move_speed: float = 5.0

func current_speed() -> float:
	return move_speed
