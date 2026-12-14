interface Named {
    shared formal String name;
}

interface Aged {
    shared formal Integer age;
}

class Person(shared actual String name, shared actual Integer age)
        satisfies Named & Aged {}

String badge(Named&Aged person) => "``person.name`` (``person.age``)";

shared void run() {
    print(badge(Person("Ada", 36)));
}
