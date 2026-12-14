class Dog:
    def speak(self):
        return "woof"


class Robot:
    def speak(self):
        return "beep"


def announce(speaker):
    return speaker.speak()


assert announce(Dog()) == "woof"
assert announce(Robot()) == "beep"
print(announce(Dog()), announce(Robot()))
