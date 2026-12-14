// Transpile with: xtendc Greeter.xtend -> emits readable Greeter.java
// Compile and run the generated Java: javac Greeter.java && java Greeter
class Greeter {
    def static String greet(String name) '''Hello, «name»!'''

    def static void main(String[] args) {
        println(greet("Ada")) // Hello, Ada!
    }
}
