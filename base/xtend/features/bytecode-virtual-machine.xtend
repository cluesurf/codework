// Compile to portable JVM bytecode (.class) and run on the managed JVM:
// xtendc HelloVm.xtend && javac HelloVm.java && java HelloVm
class HelloVm {
    def static String hello(String name) '''Hello, «name»!'''

    def static void main(String[] args) {
        println(hello("Ada")) // Hello, Ada!
    }
}
