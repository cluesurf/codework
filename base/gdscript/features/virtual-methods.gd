extends RefCounted

class Animal extends RefCounted:
	func sound() -> String:
		return "..."

class Dog extends Animal:
	func sound() -> String:
		return "woof"

class Cat extends Animal:
	func sound() -> String:
		return "meow"

static func run() -> Array[String]:
	var animals: Array[Animal] = [Dog.new(), Cat.new()]
	var sounds: Array[String] = []
	for animal in animals:
		sounds.append(animal.sound())
	return sounds
