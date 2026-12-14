// Compile to JVM .class bytecode: groovyc Hello.groovy
// Run on the JVM: java -cp .:$GROOVY_HOME/lib/* Hello
class Hello {
    static void main(String[] args) {
        println 'Hello, Ada!'
    }
}
