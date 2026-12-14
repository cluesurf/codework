class Dog:
    def speak(self):
        return "woof"


class Robot:
    def speak(self):
        return "beep"


def announce(speaker):
    return speaker.speak()


print(announce(Dog()))
print(announce(Robot()))
