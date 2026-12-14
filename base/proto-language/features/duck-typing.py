class Dog:
    def speak(self) -> str:
        return "woof"


class Robot:
    def speak(self) -> str:
        return "beep"


def announce(speaker) -> str:
    return speaker.speak()


assert announce(Dog()) == "woof"
assert announce(Robot()) == "beep"
print(announce(Dog()), announce(Robot()))
