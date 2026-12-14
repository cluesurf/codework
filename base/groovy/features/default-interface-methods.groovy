// Groovy 3+ supports Java-style default methods directly on interfaces.
interface Greeter {
    String name()

    default String welcome() {
        return "Hello, ${name()}"
    }
}

class PlainGreeter implements Greeter {
    final String person
    PlainGreeter(String person) { this.person = person }
    @Override String name() { person }
}

class FormalGreeter implements Greeter {
    final String person
    FormalGreeter(String person) { this.person = person }
    @Override String name() { person }
    @Override String welcome() { "Greetings, Dr. ${name()}" }
}

assert new PlainGreeter('Mia').welcome() == 'Hello, Mia'
assert new FormalGreeter('Mia').welcome() == 'Greetings, Dr. Mia'
println([new PlainGreeter('Mia').welcome(), new FormalGreeter('Mia').welcome()])
