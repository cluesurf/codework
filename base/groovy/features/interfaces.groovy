interface Greeter {
    String greet(String name)
}

class FriendlyGreeter implements Greeter {
    @Override
    String greet(String name) {
        return "Hello, ${name}!"
    }
}

String runGreeter(Greeter greeter, String name) {
    return greeter.greet(name)
}

assert runGreeter(new FriendlyGreeter(), 'Ada') == 'Hello, Ada!'
println runGreeter(new FriendlyGreeter(), 'Ada')
