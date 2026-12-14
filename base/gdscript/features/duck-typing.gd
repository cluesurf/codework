extends RefCounted

class Dog extends RefCounted:
	func speak() -> String:
		return "woof"

class Robot extends RefCounted:
	func speak() -> String:
		return "beep"

static func announce(speaker: Variant) -> String:
	return speaker.speak()

static func run() -> Array[String]:
	return [announce(Dog.new()), announce(Robot.new())]
