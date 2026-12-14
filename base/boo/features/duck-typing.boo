class Dog:
    def speak() as string:
        return "woof"

class Robot:
    def speak() as string:
        return "beep"

def announce(speaker as duck) as string:
    return speaker.speak()

print(announce(Dog()))    # woof
print(announce(Robot()))  # beep
