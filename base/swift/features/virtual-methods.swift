class Animal {
    func sound() -> String {
        "..."
    }
}

class Dog: Animal {
    override func sound() -> String { "woof" }
}

class Cat: Animal {
    override func sound() -> String { "meow" }
}

let animals: [Animal] = [Dog(), Cat()]
print(animals.map { $0.sound() })
