class Dog
    func speak()
        return "woof"

class Robot
    func speak()
        return "beep"

func announce(speaker)
    return speaker.speak()

see announce(new Dog) + nl
see announce(new Robot) + nl
