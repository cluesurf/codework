class Dog {
    function speak() { return "woof"; }
}

class Robot {
    function speak() { return "beep"; }
}

function announce(speaker) {
    return speaker.speak();
}

print(announce(Dog()) + ", " + announce(Robot()) + "\n");
