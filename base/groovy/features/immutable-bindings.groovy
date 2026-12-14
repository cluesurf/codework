import groovy.transform.CompileStatic

@CompileStatic
int immutableDemo() {
    final int port = 8080
    final int nextPort = port + 1
    // port = 9090 // compile error: cannot assign a value to final variable 'port'
    return nextPort
}

assert immutableDemo() == 8081
println immutableDemo()
