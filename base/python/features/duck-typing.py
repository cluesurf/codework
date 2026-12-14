class Dog:
    def speak(self) -> str:
        return "woof"


class Robot:
    def speak(self) -> str:
        return "beep"


def announce(speaker: object) -> str:
    return speaker.speak()  # type: ignore[attr-defined]


print(announce(Dog()))
print(announce(Robot()))
