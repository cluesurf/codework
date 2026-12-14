access(all) struct interface Named {
    access(all) let name: String
}

access(all) struct interface Aged {
    access(all) let age: Int
}

access(all) struct Person: Named, Aged {
    access(all) let name: String
    access(all) let age: Int

    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
}

access(all) fun badge(_ person: {Named, Aged}): String {
    return "\(person.name) (\(person.age))"
}

access(all) fun main(): String {
    let ada = Person(name: "Ada", age: 36)
    return badge(ada)
}
