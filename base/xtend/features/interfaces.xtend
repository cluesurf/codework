interface Greeter {
    def String greet(String name)
}

class FriendlyGreeter implements Greeter {
    override String greet(String name) '''Hello, «name»!'''
}

class InterfacesDemo {
    def static void main(String[] args) {
        val Greeter greeter = new FriendlyGreeter
        println(greeter.greet("Ada")) // Hello, Ada!
    }
}
