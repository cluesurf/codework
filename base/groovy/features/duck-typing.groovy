class Dog {
    String speak() { 'woof' }
}

class Robot {
    String speak() { 'beep' }
}

String announce(speaker) {
    return speaker.speak()
}

assert announce(new Dog()) == 'woof'
assert announce(new Robot()) == 'beep'
println([announce(new Dog()), announce(new Robot())])
