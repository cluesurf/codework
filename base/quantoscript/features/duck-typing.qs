class Dog {
    speak() {
        return "woof"
    }
}

class Robot {
    speak() {
        return "beep"
    }
}

func announce(speaker) {
    return speaker.speak()
}

print(announce(Dog()))
print(announce(Robot()))
