class Dog
	def speak
		"woof"

class Robot
	def speak
		"beep"

def announce speaker
	speaker.speak()

console.log(announce(new Dog), announce(new Robot))
