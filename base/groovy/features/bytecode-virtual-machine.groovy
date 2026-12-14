// Compile to portable JVM bytecode and execute on the managed VM:
// groovyc BytecodeDemo.groovy
// java -cp ".:$GROOVY_HOME/lib/*" BytecodeDemo

String greet(String name) {
    return "Hello, ${name}!"
}

assert greet('Ada') == 'Hello, Ada!'
println greet('Ada')
